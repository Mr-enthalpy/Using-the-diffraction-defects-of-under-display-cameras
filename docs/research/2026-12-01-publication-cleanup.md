# Research publication and workspace cleanup, 2026-12-01

The user requested a consolidated account of current findings, publication to existing remotes, and branch/workspace cleanup. Detailed research conclusions remain owned by optic_system; the root provides links and records the publication/admission distinction.

## Published optical source

The research line was fast-forwarded into maintained `udc-main` and both it and `codex/udc-task-pipeline` were pushed to `Mr-enthalpy/optic_system` at `ca54eec`. The [immutable research summary](https://github.com/Mr-enthalpy/optic_system/blob/ca54eec/docs/reports/2026-12-01-psf-research-summary.md) indexes acquisition, geometry, components, local energy and halo evidence. The previously untracked 2026-11-30 observation note is now explicitly marked historical and published with its original limits.

The source advance includes acquisition-driver and analysis code as well as reports. Full member-local no-hardware regression passed **533 tests, with 3 skipped**, using its documented virtual environment. Two earlier attempts encountered temporary-directory setup/Windows sandbox access errors; a fresh temporary directory in the normal permission context passed without test/source changes. No hardware experiment or redeployment occurred. Actual historical acquisition commits remain in the member reports; no physical-model tier acceptance follows from the software regression.

## Pins and workspace state

Neither Meta gitlink changes in this cleanup. The optical and reconstruction member checkouts are restored to the committed pins with `git submodule update --init --recursive`; detached HEAD is expected. The newer optical `udc-main` and reconstruction `main` branches remain available locally and remotely. Thus the root can be clean while the published research line remains newer than its admitted combination.

The reconstruction member had no pending edits or unpublished main commits. Its later D5.4/D6 code is not admitted as a side effect of this optical publication. No reconstruction test rerun or scientific re-evaluation is claimed here.

The root README is reduced to current direction, member ownership, durable research links and restoration instructions. Latest member reports use remote links because they are absent from the older restored pin. The exact admitted SHAs remain owned by the gitlinks, not a duplicate version table.

## Preserved and cleaned items

Fully merged, unoccupied local optical branches `codex/21-band-psf-report`, `codex/axon20-camera2-raw` and `codex/udc-task-pipeline` are removed after their histories are reachable from `udc-main`; remote feature references remain. Historical `master` and the occupied `codex/phase-c-repository-update` worktree are retained. The latter contains a separate environment and is clean in tracked files, so it is not forcibly removed.

Raw captures, ignored analysis results, private configuration and local environments are preserved in place. Generated results are not added to Git, and publication does not claim that private data were uploaded. Future development can resume with `git -C optic_system switch udc-main`; doing so intentionally makes the root gitlink working-tree status differ until restored or explicitly admitted.

Verification covers fetched remote ancestry, member regression, staged file scope, remote publication, unchanged gitlinks and final clean tracked/untracked status. Repository membership and `.gitmodules` are unchanged; no new integration combination or fresh-clone validation is claimed.
