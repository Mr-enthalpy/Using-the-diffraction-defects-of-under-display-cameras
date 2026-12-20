# UDC research

本仓负责两套具体装置的研究、证据边界和成员版本组合。新会话从[现场研究指令](docs/research/field.md)进入，可直接追查[未解释的失败块](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-15-plate-actions-review.md)。PSF 执行状态只看光学成员的[续接页](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/psf-current-state.md)及[路线图](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/roadmap.md)。

[来源与回查](docs/research/exchange.md)连接独立数学仓 `inverse-problems`。一般研究请直接打开该仓根目录，读其 README 与 START。两仓各自工作，没有互相检出、构建或统一研究路线的要求。

## UDC scope and decisions through 2026-12-10

Expanded E1/E2 experiments remain the priority for system B. The long-term shared asset is the physical forward operator and its related primitives. Networks consume those operators and are evaluated for their own tasks. The [operator research direction and engineering handoff](docs/research/2026-12-10-physics-operator-direction.md) defines what a researcher supplies before delegating equivalent implementations, GPU optimization, memory management or benchmarking.

**System A** is the LCD near-pupil prototype that produced the 2026-10 measured 21-band kernels. **System B** is the Axon 20 front camera through its own display, illuminated by the lamp/monochromator and a 50 µm pinhole via a powered off-axis parabolic mirror. In the early A/B/C poses the approximately 115+635 mm path is not a free-space point-source conjugate. Use the [later OAP and splitter geometry](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-10-oap-splitter-setup.md) for the corresponding sessions. B has no external LCD in its optical path. Hardware parameters and evidence must not be transferred between them.

System B work is published on the optical member's maintained `udc-main` branch. Start with its [current workflow](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/README.md), [apparatus register](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/reports/2026-11-30-apparatus-register.md) and [physical model contract](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/reports/2026-11-30-psf-model-contract.md). Historical campaign code is isolated under [experiments](https://github.com/Mr-enthalpy/optic_system/tree/udc-main/experiments); dated reports and private outputs are evidence references, not default operating steps. Exploratory work requires explicit validation.

## Research evidence — explicit reference

**Resume PSF work from the member's [current stage and handoff](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/psf-current-state.md), then its [roadmap](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/roadmap.md).** The [2026-12-02 stage decision](docs/research/2026-12-02-expanded-experiment-direction.md) makes expanded E1/E2 observations the main line: dense full-frame spectral baselines, representative-wavelength interventions, targeted expansion and independently reserved validation. Existing I1/I2 interpretations are frozen as exploratory baselines; repeated near-cancellation optimization and new empirical components are deferred. Complete ghost/background separation and T1/T2/T3 admission are not prerequisites for new identification experiments. Detailed progress is maintained only in the member, not duplicated here. These remote entry points also work when the local member is restored to an older admitted pin.

The [PSF evidence index](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/reports/2026-12-01-psf-research-summary.md) records findings and limits without promoting them into the normal workflow.

The observed diffraction array and repeatable weaker lattice classes provide geometric constraints for a candidate structure-factor model. The half-cell component has not been uniquely separated from complex peak shape and overlap; energy estimates remain conditional. Known B/C remote ghost cores are spatially outside the analysed region; their wings have conditional constraints, while A's overlapping ghost remains unresolved. Source, calibration/processing, acquisition drift and imaging response all belong in the uncertainty budget. T1 positions, T2 order energies and T3 full PSF have not been accepted.

The intended model is an equivalent periodic complex transmission with Fraunhofer propagation, retained cross terms and finite system response. No model output is a measured PSF. Existing negative collapse and D5.4 results remain evidence; changing intensities or incomplete peak matching do not negate observed periodic geometry.

## Conditional inverse problems, 2026-12-17

For later work at the reconstruction pin see [shared readouts](reconstruction/research/shared-readouts/README.md), [research index](reconstruction/research/README.md), [proofs](reconstruction/research/proofs/README.md) and [finite directional measurements](reconstruction/research/proofs/gauge-identifiability.md). This section preserves the original studies as references.

These mathematical examples use different optical and scene assumptions. None changes the experimental status of system B. Each note contains its own proof and a computational check, with dependencies stated in the note. The [Lean file](docs/research/2026-12-17-SpectralFactors.lean) covers only the finite factor criterion.

### Secondary paths, scene shape and calibration

The [finite-window inverse problem with a reversed secondary image](docs/research/2026-12-17-reversed-image-quotient.md) characterizes which scene quantities survive an unknown secondary-path strength. Its two-path assumptions remain unverified for system B.

The [single-spectrum diffraction example](docs/research/2026-12-17-finite-window-color.md) removes the secondary path and ties all bands to one brightness map. It proves how a larger sensor window and uncertainty in that map change spectral identifiability in a fully specified optical example.

The [two-scene spectral gain analysis](docs/research/2026-12-17-spectral-gain-quotient.md) lets the relative throughput vary across bands. It identifies a calibration ambiguity, a symmetry constraint on the diffraction measurements and conditions for jointly recovering relative gains and scene spectra in the same idealized example.

The [direct spectral readout](docs/research/2026-12-17-spectral-readout.md) derives a median-eigenvalue decoder, identifies observable spatial directions, and extracts spectral contrasts between scenes without knowing their common gain. It also proves a worst-case error formula for linear targets under bounded sensor noise.

The [sampling phase analysis](docs/research/2026-12-17-sampling-phase.md) proves how a relative shift changes five hidden directions in the ideal camera. It constructs a two-coordinate position readout and a counterexample with unknown phase-dependent black levels. Allowing one spot to change shape while preserving both marginals gives sharp local bounds on position and spectral ambiguity. Section 8 proves how many continuous calibration outputs suffice to match the fully calibrated error rate near the example image.

The [calibration message bounds](docs/research/2026-12-17-calibration-messages.md) quantify the extra information needed when a calibration must serve unknown scenes. They give sharp worst-case errors for any message budget in the local ideal model. Section 6 derives how drift between one monochromatic reference and a scene affects spectral uncertainty, including the interaction of registration and black-level errors.

### Wavelength, coherence and sampling

The [delay spectrum analysis](docs/research/2026-12-17-delay-spectrum.md) derives sharp interpolation orders for normalized diffraction patterns and constructs cameras that agree at all five nominal wavelengths. It certifies the minimum path span for a nonnegative coherent addition to vanish at all five lines under explicit nondispersive assumptions. Section 8 treats finite pixel integrals and the noise cost of extracting spectral derivatives from a narrow line.

The [blind broadband analysis](docs/research/2026-12-17-blind-broadband.md) separates the effective spectrum from normalized monochromatic responses in an ideal array of identical circular or elliptical openings. It proves stability bounds with unknown geometry, gives finite-sensor conditions and retains failed synthetic line-count estimates.

The [coset and coherence analysis](docs/research/2026-12-17-cosets-coherence.md) extracts a periodic order factor from the finite coherent OTF. It gives a conditional five-band inverse, proves the cost of allowing the full scene lattice and constructs a circular-pupil counterexample to recovering odd-order power from two OTF cosets.

The [cutoff circle analysis](docs/research/2026-12-17-cutoff-circles.md) removes the scene lattice. It separates aliased spectral images under explicit pupil and tail conditions, derives a null space from resonant hole positions and quantifies how a finite pixel area can lift that ambiguity.

### From optical boundaries to spatial color

The [spectral moment analysis](docs/research/2026-12-17-spectral-moments.md) derives observable spectral totals from optical interfaces and finite spatial moments. It proves sharp noise bounds, compares two assumptions on out-of-template light and gives a joint calibration and scene error law for a periodic pupil family.

The [rectangular edge analysis](docs/research/2026-12-17-rectangular-edges.md) reads a second spectral moment from two intersecting slope changes. It gives matching noise and finite-window bounds, including the transition when a spectral restriction is relaxed, and an exact binary mask ambiguity for partial calibration.

The [soft edge analysis](docs/research/2026-12-17-soft-edges.md) proves how a narrow transition in the pupil can reveal five spectral totals. It derives the roles of window size and noise, eliminates a shared unknown width in one regime and tests finite pixel readouts that fail when scene positions change.

The [finite calibration certificate](docs/research/2026-12-17-shift-certificate.md) converts sampled point references into bounds valid over continuous source positions. It compares a periodic square-hole array and a uniformly attenuated square of equal outer width and throughput using independent worst-case upper and lower bounds.

The [spatial color analysis](docs/research/2026-12-17-color-boundary.md) asks which side of a boundary carries which spectrum, even given both marginal distributions. It derives a noise and window resolution law and a sharp asymptotic threshold for uncertainty in a shared calibration origin. In one regime, combining four affine pixel readouts by maxima and minima gives vanishing error while the best single affine readout tends to maximal error.

## Reconstruction evidence

The reconstruction track retains system A's frozen 21-band protocol and A6 baseline. Independent R/N1 branches feed C; classification labels/losses must not train N1. Scalar simulation observations are not Bayer RAW. See the [D6 direction](docs/research/2026-11-01-d6-direction.md), member [D6 execution report](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-11-01-d6/README.md) and [D6.1 downstream protocol](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-11-02-d6.1-downstream/README.md). No B kernel substitution or new held-out model selection is authorized by the report consolidation.

## Members and admitted versions

- [optic_system](https://github.com/Mr-enthalpy/optic_system): hardware, capture, raw measurements, PSF modelling and validation. Maintained branch: `udc-main`.
- [reconstruction](https://github.com/Mr-enthalpy/reconstruction): offline protocols, measured-PSF simulation, reconstruction and task evaluation. System A history on `main` at `42c2302`. This tree pins the system B research branch `codex/ai4math-udc`, including the Lean project.

**Published research branches and admitted gitlinks are different.** The 2026-12-01 publication does not advance either pin. Inspect the exact admission with:

```powershell
git ls-tree HEAD optic_system reconstruction
```

A fresh recursive checkout therefore restores earlier member versions and may not contain the latest research reports. The remote links above intentionally remain usable in that state. Updating either pin requires a separate compatibility/admission check; `.gitmodules` branch names do not track versions automatically. See the [publication and workspace record](docs/research/2026-12-01-publication-cleanup.md).

The earlier [D0–D1 data audit](docs/research/2026-10-19-dataset-audit/README.md) preserves system A evidence, dataset construction, Face / Non-face ROI checks and oracle limits. The [21-band acquisition report](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/reports/2026-10-19-21-band-fixed-display-psf.md) and [D5 report](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-21-d5/EXPERIMENT_REPORT.md) retain detailed historical results. Acquisition commits in dated member reports remain the actual experimental versions; publishing or merging source does not hardware-validate the new head.

## Clone and restore

The SSH URL below selects the remote default branch. It does **not** restore this local reorganization. To reproduce this branch use a local clone of this repository as described in the [handoff](docs/research/exchange.md). In a fresh checkout run the submodule command only after choosing the intended root commit. Preserve existing development worktrees.

```powershell
git clone --recurse-submodules git@github.com:Mr-enthalpy/Using-the-diffraction-defects-of-under-display-cameras.git udc-research
```

To initialize the committed combination in a fresh checkout, run

```powershell
git submodule update --init --recursive
```

SSH access to all three repositories is required. Detached HEAD is normal for restored members. Before implementation work, switch the relevant member to its maintained branch or a feature branch; commit and test in that member, publish its commits, then validate the proposed combination before changing the Meta gitlink. Do not automatically run `git submodule update --remote`.

This root contains no optical modelling/training implementation, experimental data, shared environment or root build system. Raw captures, private configuration, analysis outputs and existing local environments stay outside Git. [Root rules](AGENTS.md) govern cross-repository research; each member's `AGENTS.md` governs its own code and tests. No universal spectral recovery, low-cost hyperspectral camera or system-A-to-phone equivalence is claimed.
