# Checkpoint B1 — Movement & Directional Control

**Document:** `docs/features/checkpoint_b1_movement_directional_control.md`  
**Status:** Feature specification and technical plan **drafted for review** (2026-12-04). Planning direction approved; **runtime implementation not authorized**.  
**Status update (2026-12-05):** The Creative Director accepted this specification and the thin-extension technical plan with amendments, and Quon's handoff authorized **bounded B1 implementation and validation** on the `feat/checkpoint-b1-movement` branch (no commit, merge or push). Implemented as described in §8.5. Awaiting Creative Director and human inspection (§9.2). Profile values and the 8° tolerance remain **comparison candidates**, not final tuning.  
**Status update (2026-12-06, closeout):** B1 is **accepted as the working baseline** for subsequent combat refinement, and the current B1 movement investigation is concluded. Existing tuning stays the default; Balanced and Weighted remain optional comparisons; the directional separation, accumulated walk phase and provisional 8° hysteresis are retained. See §13 and the Decision Log (*B1 — Movement & Directional Control Acceptance and Working Baseline*, 2026-12-06). Next planning priority: B2 — Aiming & Opponent Focus (not authorized).  
**Status update (2026-12-22)** — Quon accepted [Pass 02.2](checkpoint_b_pass02_enemy_interaction_integrated_duel.md) as the working single-opponent duel. B1 remains the original movement comparison. Its snapped combat compatibility rules describe B1 only.

**Milestone:** Checkpoint B — Core Combat Refinement (Approved Direction, Decision Log 2026-12-04). B1 is the first of six increments (B1–B6). It is not a prototype and has no P-series identifier.  
**Naming convention (proposed):** `docs/features/checkpoint_<increment>_<short_descriptive_name>.md`. P-series specs use `p###_…`; checkpoint increments are refinements of a shared playable scene, not standalone prototypes, so they get their own prefix. Later increments would follow (`checkpoint_b2_…`).  
**Baseline:** `main` at `a443e3c` (tag `e1-accepted`), Godot 4.7.2 stable.  
**Approvals:** Checkpoint B scope and B1 planning direction approved by Quon on 2026-12-04 (Decision Log, *Checkpoint B — Core Combat Refinement* and *B1 — Movement & Directional Control*). This document's specific mechanisms, values, files and tests are **proposals** until approved.

> **Approval boundary.** Approved: the B1 direction — keep continuous analog movement, investigate responsiveness, separate gameplay direction from the displayed sprite direction, and improve visual directional stability without changing combat. Not approved: anything in §§4–9 as implementation, any tuning value as final, and anything in B2–B6.
>
> **Update 2026-12-05:** §§4–9 are now authorized for implementation, with the amendments recorded in the Approval Record. The boundary on final tuning and on B2–B6 stands.

---

## 1. Design question

> Can the Gold King feel more natural and physically expressive without sacrificing immediate, predictable player control?

B1 refines the existing movement foundation. It does not replace it.

Evidence behind it (Decision Log 2026-12-04; E1 record §30):
- E1 inspection reported snappy movement that looked restricted to eight directions, discrete sprite direction changes, and foot sliding.
- The repository shows continuous analog travel, near-instant acceleration and braking, and eight-direction facing.

## 2. Current implementation (verified 2026-12-04)

### 2.1 Ownership

| Behavior | Owner |
|---|---|
| Input read, velocity, `move_and_slide()`, placeholder left/right flip | `game/player/player.gd` (P001), via `super._physics_process()` |
| Facing, sword, dodge, focus, health | `game/prototypes/p007/combat_king.gd` (extends `player.gd`) |
| Encounter, HUD, retry, F2 mode A/B, result line | `game/prototypes/p007_combat_foundation.gd` / `.tscn` |
| Stock-art drawing (read-only) | `game/prototypes/e1/e1_king_visual.gd`, `e1_beetle_visual.gd`, attached by `e1_presentation.gd` |

### 2.2 Actual movement settings

No scene overrides any movement or facing value. `p007_combat_foundation.tscn` sets only the King's `opponent`, the script sets only `focus_available` at runtime, and E1 changes no King property.

| Parameter | Value | Where |
|---|---:|---|
| Max speed | 5.0 m/s | `player.gd` `move_speed` |
| Acceleration | 80 m/s² | `player.gd` |
| Deceleration | 120 m/s² | `player.gd` |
| Movement deadzone | 0.20 per action | `project.godot` (`move_*`) |
| Facing deadzone | 0.35 | `combat_king.gd` `facing_deadzone` |
| Placeholder flip threshold | 0.20 | `player.gd` `facing_threshold` |
| Travel direction | continuous | `Input.get_vector` → velocity |
| Gameplay facing | 8 directions | `snap_index()` of input, or of the bearing to the focused enemy |
| Displayed facing (stock art) | 8 directions | `facing_index` |
| Walk playback | 12 fps at full speed, scaled by speed; idle below 0.3 m/s | `e1_king_visual.gd` |

These match the Creative Director's table, with three details it did not cover:
- **The deadzone is radial and rescaled.** `Input.get_vector` combines the four action deadzones into one radial deadzone of 0.20 and remaps the remaining range to 0–1. A 0.6 tilt yields an input length of 0.5, so 2.5 m/s.
- **The 0.35 facing deadzone applies to that remapped length.**
- **The placeholder sprite only flips left/right**, by P001's horizontal-input rule. It does not use the eight-way facing.

### 2.3 Derived movement timings

At 60 physics ticks per second, from `velocity.move_toward(target, rate * delta)`:

| Profile | Speed | Accel | Decel | 0→full | Stop from full | Stop distance† | Full reversal* |
|---|---:|---:|---:|---|---|---:|---|
| Existing | 5.0 | 80 | 120 | 0.063 s (4 ticks) | 0.042 s (3) | 0.07 m | 0.125 s (8) |
| Balanced | 5.0 | 45 | 90 | 0.111 s (7) | 0.056 s (4) | 0.10 m | 0.222 s (14) |
| Weighted | 5.0 | 30 | 70 | 0.167 s (10) | 0.071 s (5) | 0.14 m | 0.333 s (20) |

† Per-tick distance (velocity is reduced before each move), not the continuous v²/2a.

\* **Reversal uses the acceleration rate, not deceleration.** While input is held, P001 always uses `acceleration`, including when the new input opposes the current velocity. Lower acceleration therefore slows reversal more than starting. Under Weighted, a full reversal takes a third of a second. This is a mechanical fact, not a feel finding; see §5.3.

### 2.4 Consumers of snapped facing

| Consumer | Reads | Effect if facing became continuous |
|---|---|---|
| `try_attack()` | `facing_dir` → `attack_dir` | **Changes sword hit geometry** (`CombatSector.contains`) and arc rotation |
| `try_dodge()` neutral fallback | `facing_dir` | **Changes neutral dodge direction** |
| Facing cue (gold/cyan wedge) | `facing_dir` | Changes the attack-direction cue |
| Focus (`update_facing_toward_target`) | snapped bearing → `facing_index/dir`; placeholder flip from `facing_dir.x` | Changes focused attack and dodge direction |
| E1 King visual | `facing_index` (idle, walk, hurt, death); `facing_dir` (reverse-walk test); `snap_index(attack_dir)`, `snap_index(dodge_dir)` | Display only |
| P007 HUD debug | `facing_index`, `attack_dir` | Display only |
| `p007_regression.gd`, `e1_presentation_check.gd`, `p007_combat_diagnostic.gd` | `facing_index`, `facing_dir`, `snap_index` | Historical expectations |

Not consumers: `_is_retreating()` uses raw input; the Training Enemy never reads King facing; a directional dodge uses the continuous normalized input.

**Conclusion:** attack geometry, neutral dodge and the facing cue all depend on snapped `facing_dir`. A continuous gameplay facing must not replace it in B1.

### 2.5 Walk-cycle defect (objective)

`e1_king_visual.gd` computes the walk frame as:

`int(_cycle_time * walk_fps_at_full_speed * speed / move_speed) % 6`

`_cycle_time` is total time since the scene loaded. It is shared with idle and is never reset. The frame is that total time multiplied by the *current* speed ratio, not an accumulated phase. Any speed change rescales the whole history and jumps the frame. After 20 s, a 1% speed change moves the cycle by about 2.4 frames. This happens:
- during every acceleration and braking ramp (4 and 3 ticks today);
- continuously with partial or varying analog input.

Slower profiles make the ramps longer, so the jumps last longer. The walk also starts at an arbitrary frame.

Separately, 12 fps × 6 frames is two cycles per second, or 2.5 m per cycle at 5 m/s. Whether that matches the art's stride is a cadence-tuning question for human review. It is not established as the cause of the sliding.

## 3. Scope

### In scope
1. Preserve continuous analog travel, normalized keyboard diagonals, partial analog input, existing collision and responsive start/stop/reversal.
2. Separate the directional quantities (§4).
3. Compare three movement profiles in one playable scene (§5).
4. Add configurable hysteresis to the displayed sprite direction (§6).
5. Correct the walk-cycle phase and expose cadence for review (§7).
6. A dedicated refinement scene that keeps P007 and E1 unchanged as historical fixtures (§8).

### Exclusions
B1 does not authorize:
- independent mouse or right-stick aiming, new aim assistance, or new focus acquisition or switching;
- attack lifecycle changes, new cancellation or buffering, or new dodge or backstep mechanics;
- new enemy behavior or multiple enemies;
- sprint, stamina, block or parry, weapon variety, gold powers or relics;
- new character art, new audio or new visual effects;
- adventure integration, a permanent animation or combat framework, a settings menu, P008, or First Integrated Playable work.

Existing attack, dodge, focus and enemy rules stay exactly as in P007.

## 4. Directional separation

| Quantity | Definition in the refinement King | Used by |
|---|---|---|
| **Movement input** | `Input.get_vector(...)` (existing `_input`) | Velocity target, directional dodge, retreat classification |
| **Movement velocity** | `velocity` (existing) | Collision, walk animation |
| **Gameplay facing** (new, continuous) | Unit ground vector `gameplay_facing`. It follows the movement input direction when the input length is at least `facing_deadzone`. While focused, it follows the exact bearing to the target. Otherwise it keeps its last value. | Displayed facing (§6). Observable for B2. **No combat rule reads it in B1.** |
| **Compatibility facing** (existing) | `facing_index` / `facing_dir`: P007's eight-way snap, unchanged | Attack direction and hit geometry, neutral dodge fallback, facing cue, focus flip |
| **Displayed facing** (new) | `display_facing_index` 0–7: `gameplay_facing` with hysteresis (§6) | Stock idle, walk and hurt frames; reverse-walk test |
| **Opponent focus** | Existing `focused` / `focus_target`; P007 rules unchanged | Gameplay and compatibility facing source |
| **Committed attack direction** | Existing `attack_dir`, snapshotted from compatibility facing at swing start | Hit geometry, arc, attack frames |

**Compatibility boundary:** in B1, everything that affects hits, damage, dodge displacement or the attack cue keeps reading P007's snapped `facing_dir`. Gameplay facing and displayed facing are added beside it and feed only the presentation. B2 (aiming) and B4 (evasion) decide separately whether combat rules move onto the continuous facing.

**Facing follows input, not velocity.** This keeps P007's immediate turn on input. With slower acceleration, the King turns at once while still sliding the old way for a few ticks; the existing reverse-walk mitigation covers that visually. Flagged for human review.

**Known visible consequence:** near a 22.5° boundary, the displayed sprite can show one sector while the facing cue and the next swing use the adjacent one. The swing then draws in its true direction. That is the honest result, but it needs human review.

## 5. Movement tuning comparison

### 5.1 Profiles

| Profile | Speed (m/s) | Accel (m/s²) | Decel (m/s²) | Status |
|---|---:|---:|---:|---|
| Existing | 5.0 | 80 | 120 | P001/P007 Prototype Assumption |
| Balanced | 5.0 | 45 | 90 | Creative Director's leading candidate, not a result |
| Weighted | 5.0 | 30 | 70 | Comparison candidate |

### 5.2 Comparison mechanism (smallest practical)

- The refinement scene holds the three profiles as a constant table.
- A facilitator key (**F9**, provisional) cycles Existing → Balanced → Weighted and restarts the attempt, so one attempt never mixes profiles.
- The choice survives Retry via root-window metadata, as F2 and F7 do.
- The profile is applied to the King's existing exported `move_speed`, `acceleration` and `deceleration` in `_ready`, before the first physics tick. The movement code itself is unchanged.
- The HUD shows the active profile name.
- The default at scene start is **Existing**, so the baseline is the reference.

No settings menu, resource files or tuning framework.

### 5.3 Reversal braking (excluded from this increment)

*2026-12-05:* the implementation handoff excludes reversal-specific braking from this increment. The recommendation below is kept for a later decision.

Recommended: build B1 first with P001's reversal rule unchanged and let the human comparison reveal whether Balanced or Weighted reversal feels sluggish. If it does, a follow-up B1 adjustment would use the deceleration rate whenever the input opposes the current velocity. That cuts a Weighted full reversal from 0.333 s (20 ticks) to 0.15 s (9 ticks). It changes a movement rule, so it requires Quon's approval.

## 6. Displayed-direction hysteresis

**Rule (display only):**
1. Let *θ* be the angle of `gameplay_facing`, and *c* the centre angle of the current `display_facing_index`.
2. If `|angle_difference(c, θ)| > 22.5° + tolerance`, set `display_facing_index = snap_index(gameplay_facing)`.
3. Otherwise keep the current index.

Properties:
- **Wraparound:** correct across index 7 → 0 via `angle_difference` and `posmod`.
- **Deliberate changes are immediate:** any change of at least 45° moves the target sector centre past the threshold on the same tick.
- **Keyboard input is unaffected:** its eight directions sit exactly on sector centres.
- **Analog travel is never quantized:** velocity never reads the display index.
- **Tolerance:** exported, 0–20°.
- **Initial test value: 8°.** A stick must pass 30.5° from the current sector's centre to switch. This is a starting point, not tuning; suggested review range 5–12°.
- **Attack and dodge frames are unaffected:** they keep showing `snap_index(attack_dir)` and `snap_index(dodge_dir)`. Hysteresis never changes their direction, timing, geometry or displacement.
- **Initial state:** the display index starts equal to `facing_index` (up).

## 7. Walk-cycle consistency

1. **Phase correction (objective defect, §2.5).** Accumulate a walk phase:
   - each frame: `walk_phase += delta * walk_fps_at_full_speed * speed / move_speed`;
   - frame = `int(walk_phase) % 6`.

   Frames then advance smoothly through speed changes and never jump. Keep the walk phase separate from the idle clock.
2. **Cadence (tuning, human review).** `walk_fps_at_full_speed` stays exported:
   - test the existing 12 fps first, after the phase fix;
   - if sliding persists, try a higher value (the implementation pass may estimate the art's stride from the local frames, without committing anything derived from them).
3. **Keep unchanged:**
   - reverse playback in focused retreat (its dot test reads the displayed facing direction);
   - the 0.3 m/s idle threshold;
   - all attack, roll, hurt and death mappings;
   - the temporary art.

No strafe clips, new assets or animation system.

## 8. Technical plan (accepted 2026-12-05; as built in §8.5)

### 8.1 Recommended approach: composition plus narrow script extension

This follows the E1 precedent: a new scene instances the unchanged P007 scene, and thin subclasses add the B1 behavior. Nothing in `game/player/`, `game/prototypes/p007*`, `game/prototypes/e1/` or the historical tests changes.

| File | Change | Content |
|---|---|---|
| `game/prototypes/checkpoint_b/combat_refinement.tscn` | new | Root `Node3D` plus an instance of `p007_combat_foundation.tscn` named `P007`, with the `P007/King` script overridden to `refinement_king.gd` and `opponent` re-specified. One HUD label. |
| `game/prototypes/checkpoint_b/combat_refinement.gd` | new (~70 lines) | Attaches the refinement King visual and E1's unchanged beetle visual; F7 stock toggle (shares E1's metadata key); F9 profile cycle; applies the profile; label shows profile, tolerance, gameplay angle, display index and compatibility index. |
| `game/prototypes/checkpoint_b/refinement_king.gd` | new (~60 lines) | `extends combat_king.gd`. Adds `gameplay_facing`, `display_facing_index` and `display_hysteresis_degrees` (exported, 8). Overrides `update_facing_from_input` and `update_facing_toward_target`: each calls `super` (compatibility facing unchanged) and then updates the continuous and displayed facing. No other override. |
| `game/prototypes/checkpoint_b/refinement_king_visual.gd` | new (~50 lines) | `extends e1_king_visual.gd`. Overrides `_update_visual` to read `display_facing_index` and the accumulated walk phase. Reuses the frame loading, the static session cache, missing-art fallback and the attack/roll/hurt/death mapping. |
| `tests/checkpoint_b/b1_movement_check.gd` | new (~250 lines) | Plain `SceneTree` check (§9.1). In a subfolder, like `tests/e1/`, because the P007 input-isolation guard scans the top-level `tests/` and `game/prototypes/` folders. |
| `AGENTS.md` | edit | Add the B1 check command once it exists. |

P007's root script (encounter, HUD, Retry, F2, F3, F4, result line) runs unchanged inside the new scene. Retry reloads the refinement scene. Root metadata keeps the mode, presentation and profile choices.

**Why the code goes under `game/prototypes/checkpoint_b/`:**
- E1 sits under `game/prototypes/e1/`;
- the refinement is still temporary evaluation scaffolding;
- top-level files there would fall under the P007 guard scan.

### 8.2 Alternatives considered

| Option | Verdict |
|---|---|
| Edit `combat_king.gd` / `e1_king_visual.gd` in place | Rejected: changes historical fixtures and their tests. |
| Copy the P007 scene, King and E1 adapter into a new standalone set | Rejected: duplicates about 900 lines and splits the combat rules before B2–B5 need it. |
| Inherited scene of `p007_combat_foundation.tscn` with a root-script subclass | Viable. It needs the same King script override and a subclass of the P007 root script. Composition is preferred because it matches E1 and leaves P007's root untouched. |
| Instance `e1_presentation.tscn` | Rejected: E1's root hard-codes the original King adapter. |
| General movement/animation component or framework | Rejected by project rules (speculative). |

### 8.3 Dependency and risk notes

- **Concrete P007 types.** The refinement King `extends` `combat_king.gd`, so every `CombatKing`-typed reference keeps working: the P007 root script, the E1 adapters and the test helpers. This couples Checkpoint B to P007's script. That is acceptable for B1. B3 or B4 may need to change attack and dodge internals, and that is the point to decide whether to fork the King script. B1 does not decide it.
- **Script override on a nested instance.** Overriding a node's script in an instancing scene can reset exported values set by the inner scene. Mitigation: re-specify `opponent` in the override, and assert it in the check (opponent equals the enemy). Verify this first during implementation. Fallback: the inherited-scene option.
- **Static session cache.** `_session_cache` is declared on the E1 script, so the subclass shares it. E1 and the refinement scene reuse decoded frames within one session.
- **Duplication:** only `_update_visual` (about 30 lines) is duplicated.

### 8.4 Estimated effort

About 3–5 hours of agent implementation and validation, plus about 20 minutes of human inspection per review round. One implementation round and one tuning follow-up are expected.

### 8.5 As built (2026-12-05)

The plan in §8.1 was implemented without the fallback. The contained-scene script override preserves the `opponent` reference (re-specified in the override), the enemy's back-reference to the King, and the P007 root's signal connections. The B1 check asserts all three.

| File | Lines | Notes |
|---|---:|---|
| `game/prototypes/checkpoint_b/combat_refinement.tscn` | 37 | Overrides `P007/King`: script, `opponent`, `display_hysteresis_degrees = 8.0`. To try another tolerance, change that value in this file. |
| `game/prototypes/checkpoint_b/combat_refinement.gd` | 95 | Profiles table, F7 and F9, HUD label. |
| `game/prototypes/checkpoint_b/refinement_king.gd` | 48 | As planned. |
| `game/prototypes/checkpoint_b/refinement_king_visual.gd` | 53 | As planned. |
| `tests/checkpoint_b/b1_movement_check.gd` | 601 | §9.1. |

**Departures and details:**
1. **Added `king_asset_root` export** on the scene root, passed to the King visual. It mirrors E1's own `asset_root` export. It exists so the check can verify the missing-art fallback without moving the local art. The default is E1's path.
2. **Hurt and death** frames also use the display direction (locomotion-like poses). **Attack and roll** always show the actual committed `attack_dir` / `dodge_dir`, snapped to the nearest drawn direction, never the hysteresis direction.
3. **Walk phase is signed.** Reversed playback (focused retreat) runs the phase backwards, so a switch between forward and reversed continues from the current frame instead of mirroring it. Each new walk (after idle, an attack, a dodge or a hurt) starts at the first frame of its playback direction (0 forward, 5 reversed, as in E1). The reverse-walk test compares velocity with the displayed direction.
4. **Default walk rate unchanged** (12 fps at full speed).
5. **P007's HUD, Retry, F2, F3 and F4 run unchanged inside the scene.** F7 shares E1's presentation setting. F9's choice is stored in root metadata (`b1_movement_profile`).
6. **Known presentation effect:** after a swing or roll, the sprite returns from the action's true direction to the display direction. Near a boundary these can differ by one sector.

## 9. Acceptance criteria

### 9.1 Automated (`tests/checkpoint_b/b1_movement_check.gd`; mechanical only)

| # | Check |
|---|---|
| 1 | Analog input at 30° and 60° moves along that angle (±1°) at full speed, not a snapped 45°. |
| 2 | Full keyboard diagonal speed is at most `move_speed` + 0.01 and within 0.2 of it; it equals cardinal speed. |
| 3 | A 0.6 tilt settles at 2.5 m/s (±0.05), proving the radial deadzone remap. Input below the deadzone does not move the King. |
| 4 | For each profile: ticks from rest to full speed and from full speed to rest match §2.3 (±1 tick), stop distance matches (±0.03 m), and full reversal matches (±1 tick). |
| 5 | `gameplay_facing` follows a 30° input exactly while `facing_index` stays the P007 snap (index 1 at 30°), and both are readable. Display index changes: with tolerance 8°, sweeping the stick from 20° to 28° keeps the display on 0 while compatibility facing moves to 1; 31° switches it to 1; sweeping back to 16° keeps 1; 14° returns to 0. A 7 → 0 wraparound case is included, and a 90° jump switches on the same tick. |
| 6 | Isolation: a fixed input script traced per tick (King and enemy position, health, attack phase, dodge, swings, enemy state) is identical between tolerance 0°, 8° and 20°, with stock art on and off. |
| 7 | Focus: in Mode B, focus acquires, the compatibility facing follows the snapped bearing, `gameplay_facing` follows the exact bearing, and range release still works. |
| 8 | Combat preservation: with the Existing profile, the same scripted trace in the refinement scene equals plain P007 tick-for-tick, covering hits, a directional dodge, a neutral dodge and a focused swing. `attack_dir` is always one of the eight P007 directions. |
| 9 | Historical fixtures: the unchanged `p007_regression.gd` and `e1_presentation_check.gd` pass. `git diff e1-accepted -- game/player game/prototypes/p00* game/prototypes/p007 game/prototypes/e1 tests/*.gd tests/e1 project.godot` is empty, checked by the agent in validation and reported. |
| 10 | Missing art: with an absent asset root, the refinement visual is inactive, the placeholder is visible, the scene runs, and the trace of check 8 still matches. |
| 11 | Walk phase: under a speed ramp (Weighted start) and varying analog tilt, the walk frame never moves backwards or by more than one frame per rendered frame (except reversed playback). *As amended 2026-12-05:* the phase never changes by more than the rendered time in between × the full-speed rate. Frame skips from render timing and intentional transitions (start, reversal) are not failures. Forward walking never plays backwards, and each walk starts on its first frame. |
| 12 | The `opponent` reference survives the script override. |

*Amendments (2026-12-05):*
- Across profiles, displacement and combat outcomes may differ, because movement is intentionally different. The check instead verifies that every non-movement King value (sword, dodge, focus, facing deadzone, health) equals P007's under each profile.
- Hysteresis settings must not change gameplay under identical inputs and profile. The check also confirms that the displayed direction did differ between 0° and 20°, so the comparison exercised the hysteresis.
- Also verified: profile retention through F9, Retry and the presentation switch.
- Check 9's `git diff` is run by the agent and reported. The test itself does not run Git.

### 9.2 Human inspection (short; about 20 minutes; Quon)

**Launch.** Open the project in Godot 4.7.2. Open `res://game/prototypes/checkpoint_b/combat_refinement.tscn` and press **F6** (Run Current Scene). F5 still runs P006.
- The bottom-right HUD shows:
  - the profile and its values;
  - the presentation mode;
  - the facing line: `gameplay` angle, `display` index and `attack/cue` index (0 right, 2 down, 4 left, 6 up).
- **F9** cycles the profile Existing → Balanced → Weighted and restarts the attempt. Each run starts in Existing unless F9 was pressed in that session.
- **F7** switches stock and placeholder art. **R** / Back retries; the profile is kept.
- **F2** switches P007's Mode A and Mode B; focus with Tab / RB in Mode B. **F3** shows debug; **F4** holds the enemy still, which is useful for movement-only passes.
- **Hysteresis tolerance:** edit `display_hysteresis_degrees` under `P007/King` in `combat_refinement.tscn` (review range 5–12).

**Flow (amended 2026-12-05; no counterbalancing required):**
1. Explore all three profiles with your preferred input device.
2. Name the most promising profiles.
3. Verify those with both a physical keyboard and a physical controller.
4. Evaluate the items below.
5. Record specific preferences and shortcomings.

For each item, record Good / Acceptable / Poor plus a note. Note anything that felt wrong *before* reading the HUD.

1. Starting and stopping: is the response immediate, and is the stop precise?
2. Direction reversal: is it responsive or sluggish? (This decides §5.3.)
3. Cardinal, diagonal and intermediate stick directions: does travel feel free, not eight-way?
4. Circling the beetle unfocused, then focused.
5. Focused retreat: reverse walk, and sliding.
6. Precise positioning near the arena walls and the enemy.
7. Perceived responsiveness versus weight, per profile; which profile would you keep?
8. Visual direction transitions: sprite flicker near diagonals with a slowly rotating stick; is any change late?
9. Walk-cycle consistency: frame jumps at start/stop, and foot sliding at full and partial speed.
10. Sword and dodge: do they still go where expected? Is a sprite/cue mismatch near a boundary noticeable or confusing?

Automated checks establish correctness only. They do not establish that movement feels good.

## 10. Validation strategy

- **Each iteration:**
  - `tests/checkpoint_b/b1_movement_check.gd`;
  - `tests/e1/e1_presentation_check.gd`;
  - `tests/p007_regression.gd` (the refinement depends on P007 types, and the P007 guard scans scripts).
- **Before consolidation:**
  - the full sequence P003–P007, E1 and B1, headless, real time, sequential, as currently documented;
  - report exact counts.
- **Known P006 flake** (E1 record §26): a single failure of the P006 sword/chest check is the known intermittent result. Report it as such; do not fix it in B1.
- **Not in B1:** no `--fixed-fps 60` and no runner redesign. Test-runner optimization remains a separate potential investigation.

## 11. Presentation and licensing

- Use the accepted E1 temporary art.
- RGS_Dev stays local-only (`assets_local/`, git-ignored); nothing derived from it is committed, including any stride measurement images.
- The CC0 beetle and its `LICENSE.txt` are reused in place.
- Placeholder fallback must work.
- No builds containing the restricted art may be distributed.
- Presentation reads gameplay state and never writes it.

## 12. Risks and open questions

- **Open Questions:**
  - final tuning;
  - hysteresis tolerance;
  - walk cadence;
  - reversal braking (§5.3);
  - whether the King should face its input or its velocity under weighted profiles;
  - when combat rules move onto continuous facing (B2/B4);
  - whether B3/B4 fork the King script.
- **Risk:** the sprite/cue mismatch near boundaries may read as an aiming error. It is a presentation consequence of keeping P007 attack geometry. B2 owns its resolution.
- **Risk:** a weighted profile may conflict with the approved responsive evasion and attack startup. It is a comparison candidate only.
- **Risk:** one developer tester. Results are qualitative.

## 13. Results and closeout (2026-12-06)

### 13.1 Automated validation (2026-12-05; Windows, Godot 4.7.2, headless, real time, sequential)

- **B1 check: 70/70**, in four separate runs. In particular:
  - the measured timings matched the predicted values (§2.3) for all three profiles;
  - analog travel at 30°, 60° and 112° was not snapped;
  - Existing-profile gameplay was identical to P007 tick-for-tick in both modes;
  - hysteresis (0°, 8°, 20°) and presentation (stock vs placeholder) did not change gameplay;
  - the missing-art fallback worked;
  - the walk phase had 0 playback-rate violations. The old E1 formula, replayed on the same samples, had 103–107.
- **Full suite:**
  - P003 114/114, P004 71/71, P005 84/84, **P006 160/161**, P007 266/266, E1 17/17, B1 70/70;
  - combined **782 passed, 1 failed**. **This is not a clean full-suite pass.**
- **The P006 failure** is the known check "Space swings the sword and opens the chest; nothing else happens" (E1 record §26).
  - It failed in 3 of 3 runs on this branch, and 3 of 3 on a clean checkout of `main` without any B1 files.
  - It predates B1, recurs more often than E1 recorded (2 of 8), and remains **unresolved and uninvestigated**.
- No runtime or test file changed after these runs. The only later additions are the four `.uid` files the Godot editor generated on first open.
- **Not established by automation:** physical controller use, movement feel, and whether the animation looks better.

### 13.2 Human evaluation

**Session 1 — 2026-12-05.**
- **Setup:** tester Jason, Existing profile, keyboard.
- **Rated Good on all nine areas:** starting, stopping, direction reversal, circling an opponent, focused retreat, precise positioning, sprite direction transitions, walk animation rhythm, and sword and dodge direction.
- **Not evaluated in this session:**
  - Balanced and Weighted;
  - a preferred profile;
  - a physical controller;
  - foot sliding, separately;
  - the sprite/attack direction mismatch, separately.

  No result is inferred for these.

**Later profile comparison.** The user reported: "the movement felt the same across different modes. I couldn't feel or notice a difference."
- This is recorded as qualitative feedback: no noticeable difference between the profiles in that comparison.
- The tester, input device, procedure, HUD confirmation and attempt counts were **not recorded**.

**Interpretation:**
- **Supports:**
  - Existing movement received positive qualitative feedback.
  - No perceived benefit from the alternative tuning has been established.
  - Existing can be retained as the reversible working baseline.
- **Does not support:**
  - a finding that the profiles are objectively equivalent;
  - controller validation;
  - final production tuning.

### 13.3 Accepted working baseline

The scene for subsequent combat refinement is `game/prototypes/checkpoint_b/combat_refinement.tscn`.

**Retained:**
- Existing as the default profile;
- Balanced and Weighted, switched with F9;
- F7 presentation switching and the missing-art fallback;
- continuous gameplay facing;
- snapped compatibility facing for the existing combat rules;
- independent displayed facing with the provisional 8° hysteresis;
- the accumulated walk phase;
- the unchanged P007 focus, sword, dodge and enemy behaviour.

The P007 and E1 scenes remain unchanged historical fixtures. Closeout made no runtime changes.

### 13.4 Still open

- Physical controller evaluation.
- Final movement tuning.
- Final locomotion animation and stride cadence.
- Direction-relative movement speeds.
- Sprite and combat direction alignment.
- Eventual combat-facing precision.
- Reversal-specific braking, if evidence warrants it.

The playtest-raised candidates (direction-relative locomotion, context-sensitive evasion) are Experimental Ideas in the Combat Interaction working reference §13.5.

## Approval Record

- 2026-12-04 — Quon approved the Checkpoint B milestone scope and the B1 planning direction (Decision Log). Technical planning authorized; runtime implementation not authorized.
- Pending (2026-12-04): approval of this specification and technical plan, F9 as the facilitator key, the 8° initial tolerance, and any reversal-braking follow-up.
- 2026-12-05 — The Creative Director accepted the specification and thin-extension plan, and Quon's handoff authorized bounded B1 implementation and validation, with these amendments:
  - Start in Existing.
  - F9 cycles the profiles and restarts the attempt; the profile is kept through Retry and the presentation switch.
  - No reversal braking.
  - 8° tolerance approved **for testing**, review range 5–12°.
  - Locomotion hysteresis never carries into attack or dodge frames.
  - Walk-phase continuity defined as above.
  - Existing-profile gameplay must equal P007; across profiles only non-movement rules must be unchanged.
  - An inherited P007 scene was an allowed fallback; it was not needed.
  - No staging, commit, merge or push.

  The profile values and tolerance remain comparison candidates, not final design. B2–B6 are not authorized.
- 2026-12-06 — The Creative Director accepted B1 as the working baseline, with Existing tuning as the default, and concluded the B1 movement investigation (Decision Log, 2026-12-06). This authorizes documentation closeout only: no further gameplay refinement, and no B2 work.
