import Std

/-!
Finite factor counts and the scalar hidden in a matrix.
The physical reduction to this matrix is proved separately in the note.
-/

namespace Spectral

variable {K : Type} [Lean.Grind.Field K]

abbrev Mat (K : Type) := Nat → Nat → K

/-- A sum of r outer products. Zero factors allow padding. -/
inductive Factors : Nat → Mat K → Prop
  | zero : Factors 0 (fun _ _ => 0)
  | step {r : Nat} {A : Mat K} (u v : Nat → K) (h : Factors r A) :
      Factors (r+1) (fun i j => A i j + u i * v j)

variable {r s : Nat} {A B : Mat K}

theorem Factors.transfer (h : Factors r A) (e : ∀ i j, A i j = B i j) :
    Factors r B := by
  have eq : A = B := funext fun i => funext (e i)
  exact eq ▸ h

theorem Factors.reindex (h : Factors r A) (f g : Nat → Nat) :
    Factors r (fun i j => A (f i) (g j)) := by
  induction h with
  | zero => exact .zero
  | step u v _ ih => exact .step (u ∘ f) (v ∘ g) ih

theorem Factors.reduceRows (h : Factors r A) (c : Nat → K) :
    Factors r (fun i j => A i j - c i * A 0 j) := by
  induction h with
  | zero =>
    apply Factors.transfer (Factors.zero (K := K))
    intro i j
    grind
  | @step r A u v _ ih =>
    apply Factors.transfer (Factors.step (fun i => u i - c i * u 0) v ih)
    intro i j
    grind

-- Choose a pivot factor, even when leading factors vanish on the pivot row.
theorem pivot (h : Factors (r+1) A) (hn : A 0 0 ≠ 0) :
    ∃ c : Nat → K, Factors r (fun i j => A i j - c i * A 0 j) := by
  induction r generalizing A with
  | zero =>
    cases h with
    | @step _ _ u v h0 =>
      cases h0
      have hu : u 0 ≠ 0 := by grind
      refine ⟨fun i => u i * (u 0)⁻¹, ?_⟩
      apply Factors.transfer (Factors.zero (K := K))
      intro i j
      grind
  | succ r ih =>
    cases h with
    | @step _ M u v hM =>
      by_cases hu : u 0 = 0
      · obtain ⟨c, hc⟩ := ih hM (by grind)
        refine ⟨c, ?_⟩
        apply Factors.transfer (Factors.step u v hc)
        intro i j
        grind
      · let c := fun i => u i * (u 0)⁻¹
        refine ⟨c, ?_⟩
        apply Factors.transfer (hM.reduceRows c)
        intro i j
        dsimp [c]
        grind

theorem Factors.sub (ha : Factors r A) (hb : Factors s B) :
    Factors (r+s) (fun i j => A i j - B i j) := by
  induction hb with
  | zero =>
    apply Factors.transfer ha
    intro i j
    grind
  | @step s B u v _ ih =>
    apply Factors.transfer (Factors.step (fun i => -u i) v ih)
    intro i j
    grind

/-- A nonzero n by n scalar diagonal cannot have fewer than n factors. -/
theorem diagonal_bound {n : Nat} {a : K} (ha : a ≠ 0) (h : Factors r A)
    (eq : ∀ i j, i < n → j < n → A i j = if i = j then a else 0) :
    n ≤ r := by
  induction r generalizing n A with
  | zero =>
    cases h
    apply Classical.byContradiction; intro hn
    have hh := eq 0 0 (by omega) (by omega)
    grind
  | succ r ih =>
    cases n with
    | zero => omega
    | succ n =>
      have hd := eq 0 0 (by omega) (by omega)
      obtain ⟨c, hc⟩ := pivot h (by grind)
      apply Nat.succ_le_succ
      apply ih (hc.reindex Nat.succ Nat.succ)
      intro i j hi hj
      have h0 := eq 0 (j+1) (by omega) (by omega)
      have h1 := eq (i+1) (j+1) (by omega) (by omega)
      grind

def observation (a : K) (A : Mat K) (i j : Nat) : K :=
  (if i = j then a else 0) + A i j

/-- The two explanations can have different factor budgets. -/
theorem scalar_unique {n : Nat} {a b : K} (bound : r+s < n)
    (ha : Factors r A) (hb : Factors s B)
    (same : ∀ i j, i < n → j < n → observation a A i j = observation b B i j) :
    a = b := by
  apply Classical.byContradiction; intro h
  have hba : b - a ≠ 0 := by grind
  have d : n ≤ r+s := by
    apply diagonal_bound hba (ha.sub hb)
    intro i j hi hj
    have he := same i j hi hj
    unfold observation at he
    by_cases hij : i = j <;> grind
  omega

theorem two_factors_unique {a b : K} (ha : Factors 2 A) (hb : Factors 2 B)
    (same : ∀ i j, i < 5 → j < 5 → observation a A i j = observation b B i j) :
    a = b :=
  scalar_unique (by decide : 2 + 2 < 5) ha hb same

def block (k len : Nat) (a : K) : Mat K :=
  fun i j => if i = j ∧ k ≤ i ∧ i < k + len then a else 0

theorem block_factors (k len : Nat) (a : K) : Factors len (block k len a) := by
  induction len with
  | zero =>
    apply Factors.transfer (Factors.zero (K := K))
    intro i j
    unfold block
    grind
  | succ m ih =>
    apply Factors.transfer (Factors.step
      (fun i => if i = k+m then a else 0)
      (fun j => if j = k+m then 1 else 0) ih)
    intro i j
    unfold block
    grind

/-- Sharp converse. The equality holds on the entire observed square. -/
theorem scalar_collision {n : Nat} (bound : n ≤ r+s) (a b : K) :
    ∃ A B : Mat K, Factors r A ∧ Factors s B ∧
      ∀ i j, i < n → j < n → observation a A i j = observation b B i j := by
  refine ⟨_, _, block_factors 0 r (b-a), block_factors r s (a-b), ?_⟩
  intro i j hi hj
  unfold observation block
  grind

theorem two_three_collision (a b : K) :
    ∃ A B : Mat K, Factors 2 A ∧ Factors 3 B ∧
      ∀ i j, i < 5 → j < 5 → observation a A i j = observation b B i j :=
  scalar_collision (by decide : 5 ≤ 2+3) a b


/-- A linear operation on each row, e.g. right multiplication by T*. -/
structure RowMap (K : Type) [Lean.Grind.Field K] where
  run : (Nat → K) → (Nat → K)
  zero : run (fun _ => 0) = (fun _ => 0)
  axpy (x y : Nat → K) (c : K) :
    run (fun i => x i + c * y i) = fun j => run x j + c * run y j

theorem Factors.right (h : Factors r A) (T : RowMap K) :
    Factors r (fun i => T.run (A i)) := by
  induction h with
  | zero =>
    apply Factors.transfer (Factors.zero (K := K))
    intro i j
    exact (congrFun T.zero j).symm
  | @step r A u v h ih =>
    apply Factors.transfer (Factors.step u (T.run v) ih)
    intro i j
    exact (congrFun (T.axpy (A i) v (u i)) j).symm

/-- Read the diagonal term before projection. U may discard spatial information. -/
def mix (a : K) (A W : Mat K) : Mat K := fun i j => A i j + a * W i j

variable {Y : Type} {n : Nat} {W : Mat K}

/-- Only two properties of the optical certificate are used:
T* sends W to the identity and kills the differences invisible to U. -/
theorem sensor_unique (U : Mat K → Y) (T : RowMap K)
    (unit : ∀ i j, i < n → j < n → T.run (W i) j = if i=j then 1 else 0)
    (kernel : ∀ X X' : Mat K, U X = U X' →
      ∀ i j, i < n → j < n → T.run (X i) j = T.run (X' i) j)
    {a b : K} (bound : r+s < n) (ha : Factors r A) (hb : Factors s B)
    (same : U (mix a A W) = U (mix b B W)) : a = b := by
  apply scalar_unique bound (ha.right T) (hb.right T)
  intro i j hi hj
  have h := kernel _ _ same i j hi hj
  change T.run (fun k => A i k + a * W i k) j =
    T.run (fun k => B i k + b * W i k) j at h
  simp only [T.axpy, unit i j hi hj] at h
  unfold observation
  by_cases eq : i = j <;> grind


def rows (A : Mat K) (k len : Nat) (a : K) : Mat K :=
  fun i j => if k ≤ i ∧ i < k + len then a * A i j else 0

theorem rows_factors (A : Mat K) (k len : Nat) (a : K) :
    Factors len (rows A k len a) := by
  induction len with
  | zero =>
    apply Factors.transfer (Factors.zero (K := K))
    intro i j
    unfold rows
    grind
  | succ m ih =>
    apply Factors.transfer (Factors.step (fun i => if i = k+m then a else 0) (A (k+m)) ih)
    intro i j
    unfold rows
    grind

/-- Split the actual compensator W among two admissible spatial terms. -/
theorem sensor_collision (U : Mat K → Y) (a b : K)
    (tail : ∀ i j, r+s ≤ i → W i j = 0) :
    ∃ A B : Mat K, Factors r A ∧ Factors s B ∧
      U (mix a A W) = U (mix b B W) := by
  refine ⟨_, _, rows_factors W 0 r (b-a), rows_factors W r s (a-b), ?_⟩
  apply congrArg U
  funext i j
  unfold mix rows
  by_cases h : r+s ≤ i
  · have hij := tail i j h
    grind
  · grind

/-- Exact criterion for recovery of the hidden scalar with two factor budgets. -/
theorem sensor_iff (U : Mat K → Y) (T : RowMap K)
    (unit : ∀ i j, i < n → j < n → T.run (W i) j = if i=j then 1 else 0)
    (kernel : ∀ X X' : Mat K, U X = U X' →
      ∀ i j, i < n → j < n → T.run (X i) j = T.run (X' i) j)
    (tail : ∀ i j, n ≤ i → W i j = 0)
    (nontrivial : (0 : K) ≠ 1) :
    (∀ a b : K, ∀ A B : Mat K, Factors r A → Factors s B →
      U (mix a A W) = U (mix b B W) → a = b) ↔ r+s < n := by
  constructor
  · intro recover
    by_cases h : r+s < n
    · exact h
    · obtain ⟨X, X', hx, hx', same⟩ :=
        sensor_collision (r := r) (s := s) (W := W) U 0 1
          (fun i j hi => tail i j (by omega))
      exact False.elim (nontrivial (recover 0 1 X X' hx hx' same))
  · intro bound a b X X' hx hx' same
    exact sensor_unique U T unit kernel bound hx hx' same

#print axioms sensor_iff
#print axioms two_factors_unique
#print axioms two_three_collision
#print axioms sensor_unique
#print axioms sensor_collision

end Spectral
