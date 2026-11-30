# Under-display camera PSF: measurement, physical model, reconstruction

Current direction, revised 2026-11-30. The project has two tracks that share a name and little else. The **reconstruction track** keeps the frozen 21-band Deep Unrolling protocol running on system A's measured kernels; D5/D6 work continues there unchanged. The **measurement track** is system B, the real under-display camera, where new PSF evidence and the physical PSF model are produced. Text dated 2026-11-01 described one LCD-based platform doing both; that no longer matches the bench.

**Two apparatus exist and must not be mixed (registered 2026-11-30).** System A is the LCD near-pupil prototype of 2026-10; it produced the 21-band kernels behind the frozen `reconstruction` protocol. System B is the Axon 20's own under-display camera, measured since 2026-11-25 with the monochromator, a 50 um pinhole and the display driven black. B has no LCD in its path; its periodic structure is the phone's display layer, whose layout is not available. Pitch, pupil mask, display mapping and CFA behaviour belong to one system and must never be read across. The full record is [the apparatus register](optic_system/docs/reports/2026-11-30-apparatus-register.md) on member branch `codex/udc-task-pipeline`.

```text
Reconstruction track (frozen, system A kernels):
  measured LCD PSFs -> reproducible simulation -> full 21-band N1 reconstruction
                          independent R branch -> aligned downstream C
                             -> documented limits and real-UDC interfaces

Measurement track (current, system B):
  raw point-source captures -> physical per-band PSF model -> three validation tiers
                             -> explicitly admitted kernels -> same reconstruction interface
```

The LCD-near-pupil apparatus is a controlled method prototype, not an optical equivalent of a commercial UDC. PSF, Bayer, sampling, noise and field-dependence assumptions cannot be transferred without calibration. Those caveats describe system A. System B is a phone UDC path and carries its own limits instead: one phone, one field point, one black display state, an uncontrolled vendor patch, no absolute radiometry and an unmeasured monochromator linewidth. Reliable local spectral-difference recovery is no longer a prerequisite for the prototype's independent reconstruction test. Negative D5.4 results remain archived; no universal spectral or downstream sensing gain is implied.

Next line, decided 2026-11-30: replace measured-kernel calibration with a **physically constrained per-band PSF model** for system B — an equivalent periodic complex transmission, Fraunhofer diffraction, a finite system response, and a small number of parameters that each have a measurable physical meaning. The existing results are its foundation, not its inputs: they fix the boundary conditions (camera-frame static structure, saturated core, no sampling moire) and the residuals the model must explain. The coherent model has not yet been fitted; the initial collapse test and follow-up measurements are recorded below. The [design contract](optic_system/docs/reports/2026-11-30-psf-model-contract.md) fixes the model form, the identifiability of each parameter, the three separate validation tiers and the non-claims; it contains no results.

D6 starts with a frozen G4 evaluation of the existing A6/control checkpoints, independent R/N1/C data flow, bounded downstream feasibility and a real-RAW calibration contract. Scalar observations must not be passed as Bayer. Any simulation-only R adapter identifies its privilege and limitations. The detailed decision is [recorded here](docs/research/2026-11-01-d6-direction.md); execution belongs to the reconstruction member. The `reconstruction` pin is unchanged.

The member's [D6 execution report](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-11-01-d6/README.md)
records the frozen G4 evaluation, independent simulation interface checks and
downstream exposure audit. The [D6.1 downstream protocol](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-11-02-d6.1-downstream/README.md)
records data readiness and the frozen development experiment. Both are merged
into the member's main branch; the Meta gitlink still retains its earlier
admission. Consult the member reports for detailed results and remaining acceptance.

## Workspace ownership

This Meta Repository is the unified research entry point. It owns research context, planning, experiment acceptance, cross-repository coordination and verified Git Submodule version pins. Engineering implementations remain in independent repositories.

The current members are:

- **optic_system**: camera/LCD/TLS hardware, calibration, capture, measured PSFs, and the physical per-band PSF model of system B. See [README](optic_system/README.md) and [local rules](optic_system/AGENTS.md).
- **reconstruction**: offline dataset protocols, measured-PSF simulation, spectral representations and task evaluation. See [README](reconstruction/README.md) and [local rules](reconstruction/AGENTS.md). The admission pin now points at the member `main` commit that carries the merged D5.3 block and the report corrections (`ef07c1b`); the independent research that used to live on `codex/*` branches is merged there and those branches are deleted. `optic_system` now admits its `udc-main` head, advanced on 2026-11-27 from the 2026-10-17 milestone to `7ae87ab`. Branch names quoted inside older member reports are historical.

This root does not store experimental data, implement optical models or run training. It has no shared Python environment or root build system.

## Current research status

On 2026-12-01 system B completed a [three-pose acquisition and restoration](optic_system/docs/reports/2026-12-01-ghost-series-acquisition.md). Its [initial observation analysis](optic_system/docs/reports/2026-12-01-ghost-series-observations.md) records repeated per-plane monochromatic peaks, white starbursts and oppositely moving off-axis candidates, with clipping and operator-identified room leakage kept explicit. No physical-model fit, ghost subtraction or T1/T2/T3 acceptance is claimed. The earlier [B1 halo-collapse failure](optic_system/docs/reports/2026-11-30-b1-collapse-result.md) is preserved. These reports live on the member development branch `codex/udc-task-pipeline`, outside the admitted gitlink; this status link does not advance either member pin or change the frozen reconstruction protocol.

The subsequent [three-pose quantitative analysis](optic_system/docs/reports/2026-12-01-three-pose-analysis.md) uses a C600 retake and newly matched dark after the room-light condition changed. It rejects wavelength-only fixed-shape collapse on each pose's common observable halo domain, while exposure seams and unresolved order identity still limit energy and full-PSF acceptance. This is member-branch research evidence; the model validation tiers and admitted pins remain unchanged.

The [visual and numerical lattice exploration](optic_system/docs/reports/2026-12-01-lattice-exploration.md) supports an ordered two-dimensional diffraction peak array and supplies initial lattice vectors, using raw-image inspection, candidate-position periodicity and masked image autocorrelation. Incomplete peak matching and changing intensities do not negate this geometric evidence. The [endpoint stability follow-up](optic_system/docs/reports/2026-12-01-three-pose-followup.md) also detects same-band shape changes after recentering, so cross-band residuals cannot be attributed solely to wavelength. These remain exploratory member-branch results, with no pin advancement.

The current [D0–D1-Data research audit](docs/research/2026-10-19-dataset-audit/README.md) records the 21-band PSF evidence link, dataset acquisition, standardized Face / Non-face ROI production, quality checks and limited oracle baselines. The present task is fixed-candidate-region Face / Non-face; identity recognition and presentation-attack detection are separate tasks. Subsequent D2 simulation and small N1 unrolling experiments belong to `reconstruction`, with their own versioned reports. The three-band proxy is not a calibrated RGB baseline.

The following paragraph records the earlier hardware milestone; the 21-band report linked in the audit above is now also inside the admitted member version.

On 2026-10-17 the UDC-like prototype completed its first real calibration and fixed-display 450/550/650 nm measurement cycle, verified acquisition-to-analysis delivery, and repeated wavelength-response diagnostics. The configured system showed repeatable wavelength-dependent PSF shapes. Separating the display contribution from source, lens and sensor effects, and establishing useful spectral/material task information, remain the next research questions.

The member owns the [dated experimental acceptance and limitations](optic_system/docs/reports/2026-10-17-fixed-display-psf.md) and [local measurement roadmap](optic_system/docs/roadmap.md). The workspace now admits the combined dual-host workflow and acquisition-integrity fixes through its exact gitlink; a newly integrated software version is distinct from the historical experiment's acquisition commit. Raw data, private host configuration and generated experimental outputs remain outside Git.

The separately authorized Axon 20 phone experiment has a [2026-11-23 exposure-response report](optic_system/docs/reports/2026-11-23-axon20-exposure-response.md) in the member development line (`codex/udc-task-pipeline`, report commit `8fe84c7`). Exposure-response diagnostics are complete; calibrated flat-field/radiometric linearity and point-source PSF acceptance remain pending. This report was development evidence outside the admitted gitlink when it was written; the 2026-11-27 pin advance (`7ae87ab`) now includes it, so a recursive clone retrieves it. Detailed observations and the actual acquisition version remain in the member report; this status link does not constitute software integration or optical equivalence with the LCD prototype.

The phone's [2026-11-25 remote-environment deployment](optic_system/docs/reports/2026-11-25-axon20-remote-environment.md) is also documented in that member development line. It records the independently deployed host tools and desktop-ADB/SSH access checks while preserving the old optical acquisition environment. The 2026-11-27 pin advance (`7ae87ab`) now includes this deployment record, so a recursive clone retrieves it; it adds no new optical measurement or scientific acceptance.

The [2026-11-25 task-pipeline refactor](optic_system/docs/reports/2026-11-25-udc-task-pipeline.md) implements separate LCD laboratory and real-UDC Camera2 tasks on member branch `codex/udc-task-pipeline`, with shared array-level ROI/center analysis. Its [reuse and replacement map](optic_system/docs/task_pipeline.md) preserves source-specific calibration, records and coordinates. Local/remote software checks and existing-data replay are documented separately from future physical capture acceptance. The 2026-11-27 pin advance (`7ae87ab`) includes this migration; it changes the admitted software version, not the research ontology.

The member's subsequent [first new-pipeline dark acceptance](optic_system/docs/reports/2026-11-25-udc-pipeline-dark-acceptance.md) records an actual phone capture/export/decode success with independent observation/file checks. It accepts this dark-path execution, while preserving first-frame effects and the distinction from radiometric, point-source or wavelength-mechanism evidence. The exact host-task and Android acquisition commits remain in that dated report; the 2026-11-27 pin advance (`7ae87ab`) includes the record, which remains evidence for the dark path only.

The subsequent [400–700 nm phone camera-parameter experiment](optic_system/docs/reports/2026-11-25-udc-band-camera-parameters.md) records 31 nominal TLS settings without a bandpass filter, exposure selection by the maximum pixel over all frames, and a 14 µs search start for the resumed bands. Independent checks accept the selected exposures and acquisition records for that fixed setup; source spectral purity and PSF wavelength mechanisms remain unverified. This phone experiment is now inside the admitted `optic_system` gitlink (`7ae87ab`); it does not change the LCD reconstruction's 21-band protocol.

Its subsequent [31-band ROI/PSF analysis](optic_system/docs/reports/2026-11-25-udc-roi-psf-processing.md) derives fixed crops and signed unit-total kernels from the existing phone confirmations, retaining original amplitudes and recording background/noise limitations. It is offline development evidence, with separate acquisition and processing commits, and does not certify nonnegative physical kernels. The 2026-11-27 pin advance (`7ae87ab`) includes the analysis without changing that limitation.

The [2026-11-26 RAW-provenance audit](optic_system/docs/reports/2026-11-26-udc-raw-provenance.md) answers whether the Axon 20 front stream bypasses the ISP, using existing exports only. It separates what the data shows (Bayer mosaic, linear exposure response, no demosaic/AWB/tone-curve/denoise signature, a quad-CFA sensor read out binned at 3264×2448) from what it cannot show (HAL-declared lens shading correction, any linear RAW-domain gain, display-dependent vendor processing). Reconstruction and downstream results that rest on "this is a RAW measurement" keep that narrower, documented meaning. The 2026-11-27 pin advance (`7ae87ab`) includes this audit; the 21-band protocol is unchanged.

The phone's own [2026-11-27 five-band measured-PSF sweep](optic_system/docs/reports/2026-11-27-udc-five-band-psf-sweep.md) measured 450/500/550/600/650 nm under one fixed display state at 750 mm, with the 50 µm pinhole and an HDR ladder carrying interleaved drift references. All five bands passed the pre-declared hard criteria. The cross-range plane contrast is `B/R(450)/B/R(650) = 306` and `R/G(650)/R/G(450) = 9.57`. The normalised radial shape does not separate into different envelopes (r ≤ 20 px enclosed fraction 0.785–0.817, half-flux ring 2–5 px, peak within 2 binned pixels), so the session bounds a shape difference at the 3–5 % per-ring level rather than resolving one. The member report records the limits that matter: at 450 nm the R/G ratio is made of two CFA-leakage terms, so the 306× contrast is a conservative bound; the drift correction is inside its own scatter on three bands; there is no spectral-purity or radiometric claim; five bands were captured at 50 nm spacing with nothing below 450 nm; and the 1 m reference geometry is not matched. This is phone-under-display evidence from a laboratory point source, not a scene-level UDC imaging measurement, and not a change to the frozen 21-band `reconstruction` protocol.

On 2026-11-30 a review of the modelling assumptions established that the five-band sweep and the B2 rotation sessions ran on **system B** — the phone's own under-display path — while the 21-band kernels behind the frozen reconstruction protocol are **system A**'s, from the LCD prototype. The two had been described with shared words throughout November. The [apparatus register](optic_system/docs/reports/2026-11-30-apparatus-register.md) now records both rigs field by field, the system-specific meaning of `gate`, `pass-through` and `P1/P2/P3`, which report belongs to which system, and the four facts still unconfirmed. Four sentences in earlier reports were corrected in place: the five-band report's self-description, one "LCD grid" phrase in the B2 method, one "no grating in the path" inference in the B2 result, and one "LCD stack" phrase in the five-band limits. The measurements, ladders, criteria and numbers are unchanged. One conclusion weakened: the broadband pass-through removes the monochromator's wavelength selection, not the display in the light path, so it bounds the shared ~12 % radial residual as *not tied to the source spectrum* but does not separate structure from apparatus. One conclusion strengthened: the same azimuthal structure at 450 nm, 550 nm and broadband is evidence the star belongs to the display rather than the source.

## Member version admitted on 2026-11-27

The `optic_system` gitlink advances from the 2026-10-17 fixed-display milestone (`e616214`) to `7ae87ab` on `udc-main`, spanning 19 member commits: the verified 21-band fixed-display PSF record, the Axon 20 Camera2/RAW probe and no-root validation, occluded-dark and exposure-response diagnostics, the remote-host deployment, the separate LCD/UDC task pipelines, the 31-band peak-safe exposure and ROI/PSF records, the RAW-provenance audit, HDR bracket fusion and its controls, session preparation with build signing and preflight, and the five-band sweep above. `udc-main` was fast-forwarded to the same commit and pushed; every report linked in this status was verified present at the pinned commit, and the member checkout was clean when the gitlink was taken. The pin records the admitted software version only: no member code was changed for this update, no hardware was re-run, and the acquisition commits named inside the dated reports remain the actual experimental versions. The frozen 21-band `reconstruction` protocol and its pin are untouched.

## Working-tree state, 2026-11-30

The submodule pins are **unchanged**: `optic_system` at `7ae87ab` on `udc-main`, `reconstruction` at `ef07c1b`. The two 2026-11-30 registry documents, and every link this README now makes to them, live on `optic_system` branch `codex/udc-task-pipeline` (through `3511ec8`) and on `reconstruction` `main` (through `42c2302`). Both are pushed, so the commits are retrievable, but a fresh recursive clone restores the older members and will not contain those documents until the pins advance.

Advancing them is a separate, deliberate act:

* the `optic_system` advance would also admit the two-angle re-shoot driver (`5a0957d`) into the pin, which is code, not documentation;
* the `reconstruction` advance would admit the frozen-G4 protocol and D6 pipeline commits that the 2026-11-27 admission deliberately left out of the pin.

Neither should happen as a side effect of a documentation clean-up.

## Clone and restore

```powershell
git clone --recurse-submodules git@github.com:Mr-enthalpy/Using-the-diffraction-defects-of-under-display-cameras.git udc-research
```

After an ordinary clone:

```powershell
git submodule update --init --recursive
```

SSH access to the root and both member repositories is required. Submodules have independent Git histories and can be cloned and developed without this workspace. The Meta Repository locks each member to a specific commit; it never automatically follows the newest branch commit. The branch in `.gitmodules` identifies the development line, while the committed gitlink determines the restored version.

A restored submodule normally has a detached HEAD. Before changing its code, switch to its development branch or create a feature branch inside that repository. Commit and test there first, verify compatibility, then explicitly update and commit the Meta Repository gitlink. Do not use `git submodule update --remote` as an automatic update workflow.

[Root AGENTS.md](AGENTS.md) defines research coordination; member instructions define local implementation and testing. Software tests do not establish the optical mechanism or replace real hardware validation.

## Research branch for review

The [D2 report](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-20-d2/README.md)
and [revised architecture](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/architecture.md)
are retained on the independent reconstruction research branch. Current D5 status
is recorded in the [D5 experiment report](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-21-d5/EXPERIMENT_REPORT.md).
The [D5.2 single-GPU server run](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-28-d5.2-server-run/README.md)
adds 24,800 measured-PSF A6 steps on the acceptance test server (RTX 3090), ended by the
pre-declared patience rule: best-checkpoint validation PSNR 30.725 dB, SSIM 0.9400,
SAM 9.899°, high-frequency relative L2 0.762. Longer training clearly reduces the early
high-frequency deficit, but what dominates the remaining error is not established.
The [S1/S3 matched pair](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-28-d5.2-s1-s3/README.md)
then trained chromatic and achromatic arms under identical data, config and seed: the
chromatic arm is 0.42 dB better in PSNR and 0.063 lower in high-frequency error, in 9/9
scenes, while spectral-angle error does not improve. Both remain validation-only results
without a frozen-test evaluation.
The [D5.3 mechanism block](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-29-d5.3/README.md)
repeats the pair with three seeds at a uniform 400-epoch budget and adds a
fixed-wideband counterfactual test. SSIM, spatial-gradient and measurement-residual
gains pass a pre-registered stability rule in 3/3 seeds; the PSNR and high-frequency
gains are directionally consistent but fail the scene-consistency clause, and SAM moves
the other way. The counterfactual result is negative for the spectral-information
claim: an achromatic operator is exactly blind to zero-sum spectral changes, the
chromatic difference is invisible per pixel although detectable as an integrated
pattern, and the frozen reconstructor recovers 1.9% of it with no directional
agreement. A [per-band breakdown](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-29-d5.3/per_band_analysis.md)
adds one dimension that moves opposite to the spectral-angle error: the chromatic
arm is lower in 21/21 bands and in all three seeds, and 19/21 bands clear the
cross-seed spread, but only 6/21 also pass the per-seed scene-consistency clause,
so the 450/460 nm and 600-650 nm bands are explicitly not claimed. The dimension
is therefore reported as a direction with limited stability, not as a win. The
[S3 control](https://github.com/Mr-enthalpy/reconstruction/blob/main/docs/reports/2026-10-29-d5.3/s3_control_analysis.md)
then replaced the mean kernel with a real 550 nm band kernel, same code, same
budget, three seeds: the direction does not flip and six of eight metrics now pass
the rule, so the spatial advantage does not depend on that particular mean-kernel
choice. Two band-independent references do not rule out frequency-response effects
in general, and the larger gap is entirely due to the 550 nm reference arm being
weaker (0.127 dB), so the S1 figure of +0.32 dB remains the conservative one and no
"+0.44 dB" claim is made. S4 is not executed.
The approved baseline separates task-independent spatial-spectral reconstruction
from frozen reconstructor plus downstream classification. The architecture
revision and pilot results are not a claim of newly accepted training. The
`reconstruction` pin remains unchanged.
