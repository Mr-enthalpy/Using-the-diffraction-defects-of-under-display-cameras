# D6 research decision — 2026-11-01

The user replaces a mechanism-first acceptance goal with an LCD computational
imaging prototype and preparation for real UDC migration. D5.4's natural-statistics
perturbations, noise scans, privileged inverses and frozen-network failures remain
archived in reconstruction commit `aee8675e4554e320e4992395325024cdffe6b0c7`.
They do not prove real UDC spectral impossibility, a neural-capacity cause or
inevitable success from larger models. No further D5.4 optimization is scheduled.

Current acceptance comprises reproducible measured-PSF simulation, full 21-band
A6 outputs, independently frozen reconstruction evaluation, traceable R/N1/C
processing and explicit migration inputs. Reliable local spectral-difference
recovery is not required before G4 or bounded integration. Keep A6; no A-large or
C6 training is required. N1 remains independent of task labels and losses.

G4 is explicitly authorized on the existing 14 reconstruction holdout scenes,
using the already selected three seeds and predetermined Chromatic/Achromatic
controls. Freeze protocol and implementation before loading cubes. Report every
scene, source, seed, metric and failure. Test results cannot select models,
normalization, hyperparameters or favourable subsets. The original holdout is
then consumed for this record, not available as a fresh future test.

D6 first establishes an explicitly simulation-only R adapter because D5 scalar
observations do not implement the existing Bayer frontend's input. R and N1 run
independently; C receives aligned outputs. RGB-only versus RGB+N1 feasibility
requires identical candidates/groups, comparable head capacity, retained hard
negatives and an audit against N1 training exposure. Legacy UWA/CAVE source bias
and previously viewed splits cannot be hidden by a new experiment name.

Real UDC migration requires Bayer RAW, exposure and black levels, display state,
spectral response, wavelength-dependent PSFs, spatial sampling, field dependence,
noise and independent calibration/validation. The LCD-near-pupil arrangement is
not an optical equivalent. Empirical downstream representation gains would not
alone establish additional physically identifiable spectral information.

The reconstruction member owns implementation, protocols and execution reports.
The optical member is unchanged. This decision does not advance either gitlink
or authorize deployment to an acquisition machine. Detailed progress is maintained
only in the owning member, not duplicated here.
