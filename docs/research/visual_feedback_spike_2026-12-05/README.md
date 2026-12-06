# Visual Feedback Capability Spike: Evidence (2026-12-05)

This folder holds the preserved evidence from the bounded Visual Feedback Capability Spike.
- **Full record and analysis:** `docs/working/GOLDKING_VISUAL_FEEDBACK_SPIKE_WORKING_v0.1.md`.
- **Decision:** `docs/GOLDKING_DECISION_LOG.md`, entry *2026-12-05 — Visual Feedback Capability Spike Closeout*.

**Status:** research evidence only.
- `runner/vf_runner.gd` is a historical experiment script, **not approved tooling**. Do not move it into `tests/` or `game/`, and do not adopt it without a separate decision.
- Godot does not import this folder, because `docs/.gdignore` excludes the whole `docs/` tree.

**Integrity:**
- Every file except this README and `SHA256SUMS.txt` is a byte-identical copy of the original scratch output.
- The one exception is `evaluator/`, which was written for preservation (see below).
- All text files use LF line endings, so the repository's `eol=lf` normalization does not change them.
- Check with: `sha256sum -c SHA256SUMS.txt`, run from this folder.

**Asset status:**
- Screenshots show only repository placeholder art (`game/player/placeholder_king.svg` and the P007 training enemy) plus HUD text.
- No restricted RGS_Dev art was present in the workspace that produced them.
- No credentials, and no machine-specific paths except in the sanitized evaluator prompt (see below).

## Inventory

| Path | Contents |
|---|---|
| `runs/` | The six formal runs: `<run_id>.png` (1280×720 capture during the ACTIVE attack phase) and `<run_id>.json` (runtime snapshot of the same moment). These, and only these, were shown to the evaluator. |
| `verification/mapping.txt` | Ground truth, one line per run in **execution order**: `<id> <condition> <direction>`. Run IDs are `run_<id>`. The evaluator never saw this file. |
| `verification/run_<id>_private.json` | Private verification records (see "Two kinds of record" below). |
| `logs/00_import.log` | Headless import of the exported workspace. Original output, including the ANSI colour codes. |
| `logs/01_p007_regression.log` | `tests/p007_regression.gd` run in the exported workspace: 266 passed, 0 failed. |
| `logs/exec_<n>.log` | stdout and stderr of formal run *n*, where *n* is the line number in `mapping.txt`. The last line (`exec n exit=…`) was added by the shell wrapper. |
| `runner/vf_runner.gd` | The exact runner source used for the six formal runs. |
| `evaluator/evaluator_prompt_SANITIZED.md` | The prompt given to the evaluator. **Sanitized copy:** the absolute scratch path, which contained a local username, is replaced with `<scratch>/vf_spike/evidence`. |
| `evaluator/evaluator_report.md` | The evaluator's final report, reproduced as delivered, with a short provenance header. |
| `baseline/` | The real checkout's state recorded before the spike: `git status --porcelain`, the hash of `git diff` plus the hash of the untracked B1 spec, and SHA-256 of all 113 tracked files under `game/`, `tests/` and `project.godot`. |
| `debug_run_excluded/` | **Not one of the six formal runs.** Debug run `dbg1` (defect, right), made before the formal runs to check the pipeline. The runner's frame-counter sync check was corrected after this run, so its `sync_ok: false` reflects the old, miscalibrated check, not a real mismatch. It was not shown to the evaluator. |
| `SHA256SUMS.txt` | SHA-256 of every file above except this README. |

## Two kinds of record

- **Gameplay-only state:**
  - What it is: the `pre`, `post`, `final` and `trace` fields in each private record.
  - What it contains: phase, swing time, facing, committed attack direction, positions, hits and enemy health.
  - Result: identical for each clean/defect pair.
- **Visual verification:**
  - What it is: the `arc_yaw_*` fields, which record the SwordArc mesh's rotation.
  - Result: these intentionally **differ** between paired runs by +90° (the injected defect).
- **Where they overlap:** the `pre` and `post` dicts store gameplay fields only. The arc rotation is kept separately, in `arc_yaw_at_sample` and `arc_yaw_at_capture`.

## Excluded from preservation

- **The exported Godot workspace:** the `git archive` export of `a443e3c`, its `.godot/` import cache and the substituted LFS `.wav` objects. All of these can be reproduced from the repository.
- **Temporary comparison files** in the scratch folder.
- The original scratch folder is temporary and may be cleared. This folder is the durable copy.
