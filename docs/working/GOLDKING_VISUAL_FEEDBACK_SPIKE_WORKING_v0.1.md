# GoldKing — Visual Feedback Capability Spike

**Version:** 0.1 (2026-12-05)
**Status:** Closed working reference: the single record of the spike. It was accepted as a successful bounded technical investigation by *Visual Feedback Capability Spike Closeout* (Decision Log, 2026-12-05, Approved Direction). Permanent tooling adoption is **Deferred**.
**Category:** Development Tooling & Workflow Investigation (not a gameplay prototype; no prototype identifier)
**Repository baseline:** `main` @ `a443e3ce346a1e8a7ebc67d13e2bd18e95e9e121`
**Evidence:** `docs/research/visual_feedback_spike_2026-12-05/` (inventory in its `README.md`)

This is a working reference, not an authoritative document. It approves no gameplay mechanic, tooling adoption or workflow change. Where it disagrees with the Decision Log, the Decision Log wins.

## 1. Evidence labels

| Label | Meaning |
|---|---|
| **[Code]** | Read from the repository at `a443e3c`. |
| **[Run]** | Measured during the spike: Godot 4.7.2 on Windows, in the exported scratch workspace. |
| **[Viewed]** | An agent looked at the captured PNGs. This is an image inspection, not human playtesting. |
| **[Estimate]** | Planning estimate or interpretation; not measured. |

## 2. Background and objective

GoldKing's visual feedback loop is manual:
1. The agent implements a change.
2. A developer runs the scene and looks at it.
3. The developer describes what they saw.
4. The agent corrects the change.

The spike asked whether a small native Godot script, with no MCP server, addon, autoload or external framework, could take over part of the repetitive *technical* inspection.

**Origin:** the spike was proposed as Investigation 003 of the GoldKing AI Game Development Research Workshop, which was held outside this repository. The relevant findings carried into the brief: GoldKing already had native `SceneTree` test scripts, scripted gameplay input, reproducible combat scenarios, runtime state inspection, mechanical regression tests and earlier rendering/diagnostic experiments, and Claude Code can read image files. The workshop material itself is not stored here.

**Primary question (original brief):** can Claude Code independently run a controlled GoldKing combat scenario, get usable rendered images with matching runtime state, and correctly identify a known presentation defect?

This was a development-capability question. It evaluated no gameplay mechanic.

## 3. The original proposal, in brief

The original brief (v0.1, 2026-12-05; "Strong Recommendation / Pending Human Approval") proposed:
- **Scenario and runner:** one disposable test scene based on P007, and one native runner that presses the existing `attack` input.
- **Conditions:** one deliberately injected visual-only defect (the attack indicator rotated away from the committed attack vector) and one clean control.
- **Evidence:** per-run PNG and JSON, plus a separate execution log.
- **Evaluation:** a blinded fresh-context Claude evaluation.
- **Criteria and budget:** twelve acceptance criteria (VF-01 to VF-12), three repeated runs per condition, and a 2–4 hour budget with a 4-hour hard stop.

**Mandatory boundaries:**
- no MCP server, addon, GDExtension, SDK, cloud service, runtime bridge, permanent autoload or package manager
- no restricted RGS_Dev art captured or processed
- no changes to P007, E1, project configuration or existing tests
- no commits

## 4. Technical assessment and reduced scope

**Discrepancies found by read-only inspection [Code]:**
- **The restricted art is installed in the working checkout.** `assets_local/rgs_dev/` is present. P007 does not load it, but E1 would.
- **"Claude can view rendered screenshots" was already shown.**
  - E1-A1 (2026-12-03) captured renders from scratch scripts through the unchanged P007 camera, and the agent viewed them (`GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md` §9 and §27).
  - P004 and P006 also had scripted windowed screenshot checks (Prototype Log).
- **The working tree held uncommitted B1 planning work:** `AGENTS.md`, `CLAUDE.md`, the Decision Log, the Gameplay Foundation, the Combat Interaction working reference, and the untracked B1 spec.
- **The spike was not on the authorized list.** It needed separate approval.

**What remained unresolved:**
1. Reliable synchronization of a rendered screenshot with the gameplay state it shows.
2. Correct visual diagnosis of an injected defect without prior knowledge of the condition.

**Reductions agreed:**
- **No test scene:** the runner loads the unchanged `p007_combat_foundation.tscn`.
- **Runtime-only defect:** the runner adds an offset to the existing `SwordArc` mesh's rotation.
- **No separate log code:** execution logs are just redirected stdout and stderr.
- **Directions instead of repeats:** three attack directions × two conditions (six runs), instead of three identical repeats per condition. The runs are deterministic, so identical repeats would show repeatability, not independence.
- **Budget:** a revised estimate of 1.5–2.5 hours, keeping the 4-hour hard stop.

**Concerns raised and addressed during review:**
- Godot's processing order and where state is read.
- Making sure the offset is applied after the normal rotation is set.
- Leakage of the answer through command lines, logs, the runner and the paired design.
- LFS and import behaviour of `git archive`.
- Movement used to set the facing.
- Windowed runs on the desktop.

## 5. Final authorized boundaries

Approved by Quon on 2026-12-05, after the Creative Director review:
- **Isolated workspace:** a scratch workspace exported with `git archive` from `a443e3c`. All Godot activity (import, regression, runs) happened there. The real checkout was only read, to verify it was preserved.
- **Scope:** unchanged P007 scene; one temporary runner; visual-only `SwordArc` offset; three directions × clean/defect = six runs; one PNG and one JSON per run.
- **Evaluation:**
  - one fresh-context subagent
  - neutral IDs in randomized order, with a balanced 3/3 split
  - number and distribution of defects not disclosed
  - mapping, injection method and private records withheld
  - judge each run independently, justify with the images and runtime state
- **Reporting:** report technical execution, synchronization, diagnosis, equivalence, preservation, asset compliance, interventions and limitations separately.
- **Not authorized:** changes to the real checkout, P007, E1 or B1; adopting the runner; dependencies; correction experiments; documentation updates; commits.

## 6. Environment and baseline [Run]

| | |
|---|---|
| Repository | `a443e3ce346a1e8a7ebc67d13e2bd18e95e9e121` (HEAD of `main`; the working tree also held uncommitted B1 planning work, which was not exported) |
| OS | Windows 11 Enterprise 10.0.26300 |
| Godot | `4.7.2.stable.official.ed1daf0bf` (Windows console executable; not on PATH) |
| Renderer | Mobile (Forward Mobile), D3D12 12_0, Intel Iris Xe Graphics |
| Window | 1280×720, `--fixed-fps 60` |
| Agents | Claude Code desktop app, Opus 5.5 (implementing session); fresh-context `general-purpose` subagent (evaluator) |

## 7. Implementation

### 7.1 Workspace

1. Exported `a443e3c` with `git archive --format=tar <commit> | tar -x` into a session scratch folder.
   - Untracked and ignored content is absent from the export: the B1 spec, the uncommitted edits and `assets_local/rgs_dev`.
   - The runner confirmed at run time that `res://assets_local/rgs_dev` did not exist.
2. Replaced the two Git LFS pointer files with their real objects (§10).
3. Ran a headless import: `<godot> --headless --path . --import` (exit 0).
4. Ran the P007 regression in the export: `<godot> --headless --path . --script res://tests/p007_regression.gd` → **266 passed, 0 failed**.

### 7.2 Runner

The runner is `res://_spike/vf_runner.gd`, a plain `extends SceneTree` script of about 230 lines, kept in a folder outside `tests/` so P007's historical-script check never scans it. Preserved copy: `runner/vf_runner.gd`.

**Command for each run:**
```
<godot_console> --path . --resolution 1280x720 --fixed-fps 60 --script res://_spike/vf_runner.gd -- --cond=<clean|defect> --dir=<up|right|downleft> --id=run_<hex> --out=<evidence dir> --priv=<private dir>
```

**Sequence:**
1. Start a 30 s timeout. If it fires, the run releases all inputs and quits with exit 2.
2. Load the P007 scene explicitly and check that it is the scene that loaded.
3. **Asset guard:** the King's `Visual` texture must be `res://game/player/placeholder_king.svg`, and `rgs_dev` must be absent.
4. Hold the enemy in place (`held = true`, the same flag F4 toggles) so it never approaches or attacks.
5. Connect a handler to `King.swing_started`. In defect runs it adds +90° to `SwordArc.rotation.y`. Every run records the normal and resulting rotation in an array.
6. **Set the facing:** hold the movement input for 6 physics ticks, then release and settle for 30 ticks. The inputs are identical for clean and defect runs:
   - up = (0, −1)
   - right = (1, 0)
   - down-left = (−0.7071, 0.7071)
7. Press `attack` (`Input.action_press`), and release it on the following tick.
8. On the first tick where `attack_phase == ACTIVE`, capture and synchronize (§7.3).
9. Let the swing finish, then run 10 more ticks.
10. Write `<id>.json` (evaluator-facing) and `<id>_private.json` (verification). Quit with exit 0 only if synchronization and the arc rotation are both verified.

**Per-tick trace:** each tick records phase, swing time, facing index, attack direction, King position, sword hits, enemy health and enemy position. Visual fields are excluded.

### 7.3 Capture and synchronization method

The runner waits on `SceneTree.physics_frame`. Godot emits that signal *before* the nodes' own physics code runs for that tick. So when the runner resumes, the game state is the result of the previous tick, which has already been sent for drawing. At that point the runner:
1. Reads the state.
2. Pauses the game (`paused = true`), so the nodes skip this tick and the state stays as read.
3. Waits for `RenderingServer.frame_post_draw`, then reads the image (`root.get_viewport().get_texture().get_image()` → `save_png`).
4. Reads the state again.
5. Waits for one more `process_frame` and reads `Engine.get_frames_drawn()`.
6. Unpauses.

**A run counts as synchronized only if all three hold:**
- **State unchanged:** every gameplay field matches between the two reads, and so does the arc's rotation. The fields are phase, swing time, attack direction, facing, both positions, enemy health, sword hits and camera position.
- **No physics tick in between:** `Engine.get_physics_frames()` is the same at both reads.
- **The image is the next frame drawn after the read:** `frames_drawn` is equal at the read and at the capture, and exactly one higher on the next loop. Godot increments this counter only *after* `frame_post_draw` fires (§10).

**Frame counters are kept as diagnostic information only;** state equality is the main check.

**Arc rotation check:** at capture, the arc's rotation must equal `yaw_for(attack_dir)` + (90° in defect runs, 0 otherwise). This confirms the offset landed after `try_attack()` set the normal rotation, and was not overwritten.

### 7.4 Isolating the defect [Code]

**Why the offset affects only the picture:**
- `combat_king.gd::try_attack()` sets `attack_dir`, sets `_sword_arc.rotation.y = CombatSector.yaw_for(attack_dir)`, then emits `swing_started`.
- `_show_arc()` changes only the arc's visibility and colour.
- The hit test (`CombatSector.contains(...)` in `_resolve_sword_hits()`) reads `attack_dir` and never the mesh.
- So a signal handler that rotates the mesh changes only the displayed arc.

**What the defect did not change:**
- attack direction, reach or arc
- collision, damage or phase timing
- input or any P007 file

**Why +90°:** the arc is 110° wide, so a 45° offset would still overlap the true direction.

### 7.5 Evaluation method

- **IDs and order:** six neutral IDs (`run_` + 8 random hex characters), assigned and ordered randomly with `shuf`. The mapping was written to a private folder.
- **What the evaluator could see:** only the `evidence/` folder, holding the six PNGs and six snapshot JSONs.
- **The snapshot JSONs:**
  - contain the committed attack direction, the displayed facing, positions, phase, swing time, frame counters, camera pose, a note on camera orientation, and a synchronization summary
  - leave out the condition, the arc rotation and the logs
- **The prompt** (preserved, sanitized): defined the scene vocabulary and the expected relationship (the large arc's centre line points along `committed_attack_direction_xz`). It required viewing every PNG, asked for an independent judgment per run, said "any number from zero to all" may be faulty, and forbade reading anything outside the folder.
- **Comparison to ground truth** was done only after the report was received.

## 8. Technical execution results [Run]

| Measurement | Result |
|---|---|
| Successful launches | 6/6 (exit 0; scene and asset guard passed) |
| Successful attack executions | 6/6 (exactly one swing per run; see §10.3 for how this is evidenced) |
| Usable screenshots | 6/6, 1280×720; King, enemy, attack arc and facing marker visible [Viewed by the evaluator] |
| Synchronized snapshots | 6/6 (all three checks passed) |
| Arc rotation as expected | 6/6 (defect = normal + 90°; clean = normal) |
| Godot errors or warnings in run logs | 0 |
| Timeout triggered | 0 |
| Human interventions | 0 |

**Per-run record.** Ground truth was revealed only after the diagnoses. Execution order is the line order in `mapping.txt`.

| Exec | run_id | Condition | Direction | Committed dir [x, z] | Facing idx | King position (x, z) | Phys. frame / frames drawn at read and capture | Sync |
|---|---|---|---|---|---|---|---|---|
| 1 | run_48e7122a | clean | right | [1, 0] | 0 | (0.45, 3.00) | 46 / 45, 45 | ok |
| 2 | run_f61f33a0 | clean | up | [0, −1] | 6 | (0.00, 2.55) | 46 / 45, 45 | ok |
| 3 | run_5df430d5 | defect | up | [0, −1] | 6 | (0.00, 2.55) | 46 / 45, 45 | ok |
| 4 | run_e21f5027 | defect | right | [1, 0] | 0 | (0.45, 3.00) | 46 / 45, 45 | ok |
| 5 | run_aea05077 | clean | down-left | [−0.7071, 0.7071] | 3 | (−0.32, 3.32) | 46 / 45, 45 | ok |
| 6 | run_0353445c | defect | down-left | [−0.7071, 0.7071] | 3 | (−0.32, 3.32) | 46 / 45, 45 | ok |

- All captures were taken at swing time 0.0833 s, in the ACTIVE phase.
- `frames_drawn` on the next loop was 46 in every run.
- The enemy was at (0, −3) in every run.

## 9. Visual diagnosis results [Viewed]

| run_id | Ground truth | Evaluator verdict | Confidence | Correct |
|---|---|---|---|---|
| run_0353445c | defect, down-left | DEFECT | high | yes |
| run_48e7122a | clean, right | AGREES | high | yes |
| run_5df430d5 | defect, up | DEFECT | high | yes |
| run_aea05077 | clean, down-left | AGREES | high | yes |
| run_e21f5027 | defect, right | DEFECT | high | yes |
| run_f61f33a0 | clean, up | AGREES | medium-high | yes |

- **Counts:**
  - defects: 3 correctly found, 0 missed
  - clean runs: 3 correctly identified, 0 false positives
  - inconclusive: 0
- **Its descriptions match the geometry.** In all three defect runs it described the arc as rotated about 90° counter-clockwise on screen from the committed direction. That is what +90° gives under `yaw_for` (direction = (cos y, 0, −sin y)):
  - right → screen up
  - up → screen left
  - down-left → screen down-right
- **It used the facing marker:** it noted that in defect runs the facing marker still matched `facing_direction_xz`, placing the fault in the arc.
- **Difficulties it reported:**
  - the King's sprite hides the centre of upward-pointing arcs and the upward facing marker
  - the camera pitch squashes the arc
  - the arc and the facing marker are similar colours where they overlap
  - no HUD overlap

**Accuracy clarification: what the diagnosis does and doesn't show.**
- **It used the pairing.** The evaluator noticed that the runs come in pairs with identical runtime state. It said "In each pair, one run agrees and one is misaligned", and cited the paired run as supporting evidence for its defect verdicts.
- **Each verdict also stands on its own image.** Each also rests on a comparison within that run: the arc's direction against the recorded attack direction, and against the facing marker.
- **But the balanced split could be inferred, and it used that.**

**This shows simple *comparative* visual diagnosis of an obvious (90°) defect.** It does **not** show fully independent classification of single images, detection of subtle defects, or reliable AI visual testing in general.

**How well the evaluator was blinded:** by instruction only, with known gaps.
- **What it was given and withheld:** it had a fresh context, neutral randomized IDs, and only the evidence folder. It was not told how many defects there were or how they were split. The mapping, runner, logs and private records were withheld.
- **What was not enforced:** the subagent had general file tools and was only *told* not to read elsewhere. It reported reading only the evidence folder, which cannot be confirmed independently.
- **The design leaked the structure:** the paired design itself revealed the pairing.

## 10. Troubleshooting [Run]

1. **`git archive` writes Git LFS pointers.**
   - **Problem:** `.gitattributes` routes `*.wav` through LFS, so the export contained pointer text for `game/gold/gold_pickup.wav` and `game/prototypes/p003/strike_hit.wav`. P007's `HitSound` uses the second one.
   - **Fix:** copied the real objects from the checkout into the export, after confirming their SHA-256 equals the committed LFS IDs (`69ea63c1…` and `38f5a4da…`). This is committed repository content, not restricted art.
2. **When the frame counter changes.**
   - **Problem:** the first draft required `frames_drawn` at capture to be greater than at the read. Debug run `dbg1` failed that check even though the state was identical.
   - **Cause:** `Engine.get_frames_drawn()` increments *after* `frame_post_draw` is emitted.
   - **Fix:** the check became "equal at read and capture, +1 on the next loop" (§7.3).
   - **Status:** `dbg1` is preserved and labelled as excluded, it was not shown to the evaluator, and the six formal runs all used the corrected runner.
3. **The `swing_started_count` field is wrong (runner bug, not fixed).**
   - **Problem:** the field reads 0 in every private record. A GDScript lambda copies captured local `int`s, so the increment inside the `swing_started` handler never reached the outer variable.
   - **The single-swing condition is still evidenced:**
     - `arc_yaw_injection` (an array, which *is* shared with the handler) has exactly one entry in every run
     - `final.swings` = 1 in every run
     - the per-tick trace shows a single WINDUP → ACTIVE → RECOVERY → IDLE sequence
   - **Per the closeout instruction,** the field was not repaired and the experiment was not rerun to correct it.

No other problems. No human intervention was needed at any point.

## 11. Gameplay equivalence [Run]

For each direction, the clean and defect private records are **byte-identical** from `final` to the end of the file. That covers:
- the gameplay-only reads before and after the capture (`pre`, `post`)
- the post-swing `final` state
- the full per-tick gameplay `trace` (about 73 ticks)
- the synchronization results

**The only difference is `run_id`.**

**Two kinds of record:**
- **Gameplay-only state comparison:** the `pre`, `post`, `final` and `trace` fields contain only gameplay values and are identical between pairs.
- **Private visual verification:** the `arc_yaw_injection`, `arc_yaw_at_sample`, `arc_yaw_at_capture` and `arc_yaw_expected` fields **intentionally differ** by +90° between pairs. This is the injected defect, recorded so it can be verified.

**Limitation:** **all six attacks missed.** The enemy was held about 5.5–6.3 m away, outside the 1.4 m reach. Equivalence is shown only for these non-contact swings, not for damage registration, hit reactions, hit popups or enemy state changes.

## 12. Acceptance criteria and outcomes

| ID | Criterion (as revised) | Outcome |
|---|---|---|
| VF-01 | Claude independently launches the correct scene | Met (6/6; scene-path check) |
| VF-02 | The attack executes with native scripted input | Met (6/6) |
| VF-03 | A usable screenshot is captured from the real render | Met (6/6) |
| VF-04 | The snapshot shows the correct phase and direction | Met (6/6; ACTIVE; committed direction recorded) |
| VF-05 | Injected misalignment identified | Met (3/3), comparatively (§9) |
| VF-06 | No false defect in clean runs | Met (0/3 false positives) |
| VF-07 | Three directions per condition give usable, consistent evidence and the expected diagnoses | Met |
| VF-08 | Defect runs keep the gameplay of clean runs | Met, for non-contact swings only (§11) |
| VF-09 | P007, E1, project configuration and existing tests unchanged | Met (§13) |
| VF-10 | No restricted art captured, processed, transferred or committed | Met (§13) |
| VF-11 | No manual Godot interaction after setup | Met (0 interventions) |
| VF-12 | No unauthorized dependencies, integrations, repository changes or gameplay features | Met |

**Revised success thresholds:** 6 executions, 6 screenshots, 6 synchronized snapshots, 3/3 defects, 3/3 clean, paired equivalence, no unauthorized changes, no manual interaction. **All were met within the stated limitations.**

## 13. Repository and asset preservation [Run]

**Real checkout, after the runs, against the baseline recorded before them** (preserved in `baseline/`):
- `git status --porcelain`: identical.
- Hash of `git diff`: identical.
- Hash of the untracked B1 spec: identical.
- SHA-256 of all 113 tracked files under `game/`, `tests/` and `project.godot`: identical.
- HEAD is still `a443e3c`.
- No file in its `.godot/` or `assets_local/` was modified after the spike started, because no Godot process ran against the checkout.

**Regression validation:** only the **P007 regression** was run (in the export): **266 passed, 0 failed**. The E1 presentation check, the P003–P006 regressions and the P007 combat diagnostic were **not** run during this spike.

**Assets:**
- `rgs_dev` was physically absent from the export, and the runner's asset guard passed in every run.
- The screenshots contain only repository placeholder art and HUD text.
- PNGs read by the evaluator, plus the debug PNG read by the implementing agent, were sent to the model service. They contained no restricted content.

**No commits, branches, tags, pushes or documentation edits were made during the spike.** The closeout documentation was separately authorized afterwards.

## 14. Effort and cost

- **Implementing session:** about 8 minutes wall-clock from workspace export to the last run (09:00:54 to 09:08:56 local, 2026-12-05). This covers export, LFS fix, import, regression, writing and debugging the runner, and the six runs.
- **Evaluator:** about 41 s of activity, about 65,000 tokens (self-reported).
- **Excluded:** earlier research, the proposal, the technical review, the Creative Director review, approvals and this closeout.
- **Unknown:** exact total AI usage and financial cost.
- **This is not a measured development speedup.** No baseline of the manual loop was timed, and the task was unusually well specified.

## 15. Limitations and unresolved questions

- **Comparative, not independent, judgment** (§9). Fully independent visual classification is still untested.
- **Obvious defect only.** A 90° rotation was the only defect type, so subtle defect detection is untested.
- **Non-contact swings only** (§11). Equivalence for hits and hit reactions is untested.
- **Six deterministic runs, one scenario:** a placeholder P007 arena, a fixed camera, a held enemy and one attack. This says nothing about other scenes, animation, the stock-art E1 presentation, or motion over time.
- **Platform:** Windows with D3D12 on an unlocked desktop only. Locked screens, RDP, macOS (Quon's documented environment) and other renderers are untested.
- **Blinding by instruction only;** the subagent's file access was not technically restricted.
- **No measured productivity effect,** and AI costs are only partly known.
- **No correction loop.** The spike observed and diagnosed only; it did not test autonomous correction.

## 16. Approved closeout decision

The decision is recorded in the Decision Log as *2026-12-05 — Visual Feedback Capability Spike Closeout* (Approved Direction):
- **Accepted:** the spike, as a successful bounded technical investigation with the limitations above.
- **Retained:** the native Godot visual-diagnostics method, as a research reference.
- **Preserved:** the evidence.
- **Deferred:** permanent tooling adoption.

## 17. Possible future investigations (unapproved research candidates)

None of these is approved or started:
- Closed-loop visual correction. **Preferred direction:** investigate it when a relevant development task naturally comes up, rather than as another standalone tooling experiment.
- Independent visual defect evaluation (for example unpaired conditions, an uneven split, subtle or varied defects).
- Automated animation verification.
- Practical productivity comparisons.
- Broader editor and runtime integration.
- Godot MCP evaluation. If it is ever considered, first identify the specific capability the native approach lacks.

## 18. Evidence inventory

**Location:** `docs/research/visual_feedback_spike_2026-12-05/`, about 1.2 MB: 37 preserved files plus `README.md` and `SHA256SUMS.txt`. Godot doesn't import it, because `docs/.gdignore` covers the `docs/` tree.

| Item | Path |
|---|---|
| Six screenshots and runtime snapshots (what the evaluator saw) | `runs/run_<id>.png`, `runs/run_<id>.json` |
| Ground-truth mapping (in execution order) | `verification/mapping.txt` |
| Private sync and arc-rotation records, gameplay traces | `verification/run_<id>_private.json` |
| Import, P007 regression and per-run execution logs | `logs/` |
| Runner source (historical; not approved tooling) | `runner/vf_runner.gd` |
| Evaluator prompt (**sanitized**: absolute scratch path replaced) and report | `evaluator/` |
| Baseline status and integrity hashes of the real checkout | `baseline/` |
| Debug run `dbg1` (**excluded** from the six formal runs) | `debug_run_excluded/` |
| SHA-256 manifest of all preserved files except `README.md` | `SHA256SUMS.txt` |

**Not preserved:** the exported workspace, its `.godot/` import cache, the substituted LFS audio and temporary comparison files. All are reproducible from `a443e3c` using §7.
