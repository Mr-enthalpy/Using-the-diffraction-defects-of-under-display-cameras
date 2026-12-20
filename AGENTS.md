# UDC project rules

These instructions govern this project and its member coordination. For offline investigation within existing permissions, see [现场研究指令](docs/research/field.md). For material provenance and transfer back to the apparatus, see [材料对应页](docs/research/exchange.md). Separate research workspaces manage their own instructions. Preparing a document or a transfer does not authorize acquisition, admission, or changing member pins.

This root coordinates UDC only, including when checked out as a submodule. Start a concrete investigation from the field page. An unexplained observation can stand on its own. The reconstruction member's `docs/launch.md` applies only to an explicit request to resume its system B mathematical project. General research uses its own instructions. A transfer, review or repository visit does not start a research run.

Keep UDC independent of any parent checkout. The parent owns its UDC gitlink. Publish and verify a UDC commit before proposing a new parent pin. Keep private working notes and unpublished parent content out of this public repository.

## Research ontology

Two apparatus exist and must not be mixed. The field-level record is `optic_system/docs/reports/2026-11-30-apparatus-register.md` on the member's maintained `udc-main` line, ahead of the admitted pin; this section owns the research reading of it. At a restored pin, consult the remote member report linked from README rather than assuming the newer local path exists.

**A — LCD near-pupil prototype.** Lamp, monochromator, external monochrome LCD, FlyCapture2 camera; new results 2026-10-17 to 2026-10-19. It produced the 21-band measured kernels that the frozen `reconstruction` protocol consumes. It is not optically equivalent to a real under-display camera: its PSFs, Bayer response, spatial sampling, noise and field dependence cannot be extrapolated to a phone. A stopped producing new PSF evidence on 2026-11-25.

**B — Axon 20 under-display camera, original A/B/C poses.** The same lamp and monochromator, a 50 um pinhole via a powered off-axis parabolic mirror, f = 3.56 mm, f/2, the phone's front camera through the phone's own display driven black. The operator's approximate 115 mm pinhole-to-mirror and 635 mm mirror-to-phone distances sum to a geometric path, not a 750 mm free-space point-source conjugate; use the apparatus register's 2026-12-01 clarification. There is no LCD in this path; its periodic structure is the phone's display layer, whose layout is unavailable. One phone, one field point, one display state, no absolute radiometry, unmeasured monochromator linewidth.

For later B sessions use the run-specific geometry and reference records. The [December 10 setup](https://github.com/Mr-enthalpy/optic_system/blob/ece93e53bd5ccc8c8a1bab42bf47bc9c6793de38/docs/reports/2026-12-10-oap-splitter-setup.md) uses an OAP followed by a splitter. Neither the original distances nor the earlier proposed direct path describe that configuration. Keep reference spectra separate from absolute radiometry.

A's pitch, pupil mask and display mapping are not inputs to B, and B's measurements are not evidence about A. Words that differ between the two rigs — `gate`, `pass-through`, `P1/P2/P3` — are listed in the register and must be used in their system-specific sense.

**System B modelling contract of 2026-11-30, subject to dated amendments and the member roadmap.** Replace "calibrate a measured PSF and use it" with a physically constrained per-band PSF model of B: an equivalent periodic complex transmission, Fraunhofer propagation with cross terms retained, and a finite system response, parameterised by few quantities that each have a measurable physical meaning. The existing measurements are the model's boundary conditions and its residual budget, not the object being fitted. Peak positions, order energies and the full PSF are three independent validation tiers; none may be inferred from another. The design contract, including identifiability status per parameter and the explicit non-claims, is `optic_system/docs/reports/2026-11-30-psf-model-contract.md` (same branch). No model output may be described as a measured PSF.

Constraints that continue to hold: demonstrating universal or practically reliable spectral discrimination with the present hardware is not an acceptance prerequisite. Preserve D5.4's negative results and separate operator, reconstruction and downstream evidence. Reconstruction metrics document prototype performance; downstream improvements are empirical representation benefits unless independent physical evidence supports more. Do not claim a low-cost hyperspectral camera or universal spectral super-resolution. The frozen 21-band protocol still consumes A kernels; substituting model kernels is a protocol change with its own admission and must never be a side effect of the modelling work.

D5.4 recoverability diagnosis is archived. A6 remains the N1 baseline; larger networks are not a prerequisite for integration. The user authorized a once-frozen G4 evaluation of the 14 held-out reconstruction scenes, after committing exact models, controls, metrics and noise. Never use its results to retune or reselect. D6 implements independent R/N1 branches feeding C; classification labels/losses must not train N1. Scalar simulation adapters must be labelled simulation-only, never disguised as Bayer RAW. Dynamic display coding, material/liveness/identity tasks and real-device experiments still require separate evidence and scope. Reopen physical-recoverability or architecture research only for an explicitly justified later bottleneck.

## Ownership and instruction hierarchy

For PSF session continuity, read the optical member's maintained [current-state page](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/psf-current-state.md) and [roadmap](https://github.com/Mr-enthalpy/optic_system/blob/udc-main/docs/roadmap.md). At an older restored pin, use these remote documents rather than assuming local copies exist. The member owns the single execution-status record; do not duplicate its step table here. New plans do not advance scientific admission or authorize hardware changes by themselves.

This Meta Repository owns UDC research direction and roadmap, experiment-level acceptance criteria, cross-repository coordination, integration verification and Git Submodule version pins. Keep research decisions and integration context here when needed; do not add speculative stages or empty member directories.

`optic_system` owns camera/LCD/TLS hardware, calibration, capture, raw measurements, full-frame/ROI PSFs, the physical per-band PSF model for system B and its fitting/validation against raw measurements, and local hardware/data tests. `reconstruction` owns the historical offline protocols, measured-PSF simulation, spectral representation estimation, task evaluation and its system B studies and proof project. See the field page for the different branches. Both members keep independent code, environments and Git histories. Do not move member implementations into the root or copy source between repositories.

This file governs cross-repository research and collaboration. Each member's `AGENTS.md` governs local implementation, boundaries, tests and data contracts. Read and respect both levels before changing a member. Maintain specific development progress once in its owning repository; do not duplicate the same progress table across instruction files.

## Cross-repository changes

For any future change affecting multiple repositories:

1. Confirm the real experimental need and measurable acceptance criteria.
2. Assign each change to its owning repository.
3. Modify, test and commit independently in those repositories.
4. Verify the proposed commit combination and data compatibility.
5. Update this repository's Submodule pins last, documenting the actual validation and remaining limits.

Experimental acceptance requires traceable observations, reliable completion/failure semantics, defined coordinates and intensity handling, and repeatable wavelength-dependent evidence. Distinguish no-hardware tests, hardware smoke checks and scientific mechanism experiments. Report which were actually performed; do not infer one from another.

Keep detailed dated experimental acceptance in the owning member and link to it from the root research status. An integration may combine separately validated source branches; record its own regression/compatibility checks and preserve the experiment's actual acquisition commit. Do not retroactively claim a newly combined version was hardware-tested, or redeploy it to the acquisition host merely because a Meta pin advanced.

## Complexity control

Most work preceding the current 2026-12-01 work is exploratory. Keep its code, documents and assets outside the default workflow, with explicit historical/evidence entry points. Preserve raw evidence and narrowly admitted frozen protocols; do not promote today's exploration solely because it is newer. Maintained branches and clean workspaces are source-management facts, not scientific acceptance.

Unified research management does not merge engineering implementations. The root currently performs no experimental data storage, optical modelling or training, and has no shared Python package, virtual environment, aggregated requirements or root build system.

Without a concrete authorized need, do not introduce unified RPC/service meshes, generic artifact lifecycles, cross-repository schema registries, large workflow engines, global task schedulers, automatic code synchronization, speculative interfaces or placeholder directories for nonexistent members. Keep private device configuration, machine paths, environments and experimental outputs out of Git. Do not delete or relocate acquired data without explicit authorization.

## Source control and integration

- Each member owns its branches, commits, PRs, CI and history; this repository records compatible commit combinations through gitlinks.
- Do not automatically run `git submodule update --remote` or advance pins. A branch declaration in `.gitmodules` is not a version lock.
- Restore pins with `git submodule update --init --recursive`. Detached HEAD is normal for restoration; switch to a managed development/feature branch before producing development commits.
- Commit member code in its own history before updating a gitlink. Publish the pinned commit to the member remote so a fresh recursive clone can retrieve it.
- Uncommitted member changes are not completed integration. Verify member HEAD, cleanliness and the exact staged gitlink before committing a pin update.
- Do not rewrite other repositories' histories, force-push, replace submodules with copied source, or overwrite existing workspaces.
- Every integration must be recoverable from Git commits. Check both remotes, `.gitmodules`, the pinned SHA and a fresh recursive clone when initializing or changing repository membership.
- Use each member's documented local test environment. Keep hardware tests opt-in and report unexecuted checks accurately.

The admitted acquisition line for new PSF evidence is system B, implemented in `optic_system`. The 2026-12-01 research consolidation is published on maintained branch `udc-main`; historical feature branches may remain as provenance. The exact accepted version is recorded solely by the Git Submodule pin: publication or a branch merge does not advance scientific or software admission. Keep restored member checkouts at their pins unless actively developing; use the remote research-summary links for newer results. A future pin update must separately verify the proposed commit combination and its compatibility.
