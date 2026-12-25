# Checkpoint B • Pass 01 — Player Combat Control & Expression

**Status** — Approved Direction for B2–B4 per Quon, 2026-12-21. Quon authorized this bounded local implementation and validation under Workflow v1.0, including the five independent review amendments. Review basis `8b1b7fdd5c44668168502c1328fac771727771b8`, Decision Log entries for E1, Checkpoint B, B1, Development Passes and Pass 01 direction and assignment, Gameplay Foundation §9 and B1 §13.

**Stage 5 update (2026-12-22)** — Quon accepted the combined [Pass 02.2 duel](checkpoint_b_pass02_enemy_interaction_integrated_duel.md). Pass 01.1 remains the player-control comparison. Its earlier review criteria below describe the investigation. They do not establish independent device coverage, a preferred binding set or a separate acceptance of each trial.

**Pass 01.1** — Quon authorized local refinement of roll presentation, keyboard controls and a Hold comparison for the approved Toggle baseline. The [initial player report](../GOLDKING_PROTOTYPE_LOG.md#checkpoint-b--pass-01-initial-human-playtest) records one tester's observations. Jason's evaluation and final bindings, focus gesture and roll rate remain open. Keep Existing movement, the duel rules and the four earlier comparisons as controls. Combat difficulty and travel speed stay at the Pass 01 baseline.

**Reference** — Godot 4.7.2 stable, `game/prototypes/checkpoint_b/combat_refinement.tscn`, Existing at 5.0 m/s with 80 m/s² acceleration and 120 m/s² deceleration. Keep F9 profile comparisons, F7 stock/placeholder switching, accumulated walk phase and provisional 8° display hysteresis. Preserve P007, E1 and B1 historical scenes and tests. Changes to the snapped combat rules apply only to Pass 01.

## 1. Authorization and ownership

Quon approved the consolidated plan as amended for local implementation by Codex on the named branch `feature/checkpoint-b-pass01-player-combat`. Scope covers this brief and companion status updates, the derived scene and local scripts, generated UID sidecars and focused tests. Preserve global bindings, historical gameplay and tests. No staging, commit, push, merge, issue change, publication, third-party integration or security change. Stop at the playable handoff. See [workflow](../GOLDKING_DEVELOPMENT_WORKFLOW.md) and [decision log](../GOLDKING_DECISION_LOG.md).

## 2. Running the comparison

Open `game/prototypes/checkpoint_b/pass01.tscn` in Godot 4.7.2 and press F6. F5 stays on P006. R or Back retries. F3 shows diagnostics. F4 holds the opponent. F7 changes presentation and F9 changes movement profile, both restarting the attempt. For paired trials use the root Inspector group **Pass 01 comparisons**, change one value and restart. The direction-relative comparison initially uses 80% speed directly backward. The historical F2 mode gate is inactive.

### Reproducing the original comparison

The table gives the historical test setup. The Pass 01.1 playable checkpoint `11b0331` (originally `a88dc09` before local identity rewrite) saves Hold, 1.00× and two stop ticks. The later local working-tree variation has zero stop ticks. Historical tests that tap and release Q assume Toggle and zero stop; prior to closeout, running them against the saved defaults produced 146/159 (with two-tick stop) or 149/159 (with zero stop), whereas restoring Toggle and zero stop passed 159/159. During Checkpoint B final engineering closeout (`c2f5d36`), `tests/checkpoint_b/pass01_check.gd` was updated so `fresh()` explicitly establishes the historical Toggle/0.80×/zero-stop baseline (preserving per-test overrides) while `saved_defaults()` separately loads the unmodified committed scene via `fresh_saved()` to verify Hold focus, 1.00× roll and two-tick hit-stop behavior. The integrated duel sets its own focus, roll and stop independently. Preserve the saved scenes when comparing.

| Root Inspector property | Start | Paired trial |
|---|---|---|
| Focus Mode | Toggle | Hold |
| Roll Playback Speed | 0.80 | 1.00 (original) |
| Relative Locomotion | Off | On |
| Active Mobility | 0.70 | 1.00 |
| Hit Stop Ticks | 0 | 2 |
| Contextual Evade | Off | On |

Stop the game with F8. Open `pass01.tscn`, select the **Pass01** root in the **Scene** dock and expand **Pass 01 comparisons** in the **Inspector**. Choose **Toggle** or **Hold** in **Focus Mode**. Set **Roll Playback Speed** to **1.00** or **0.80**. Change one setting per pair, save with Ctrl+S, press F6 and verify the focus mode and roll percentage in the HUD. Repeat to restore the starting values after testing. R retries the saved scene. For the visual comparison use F7 to select stock art and confirm the King art is available. The placeholder has no roll frames.

Check the settings shown in the bottom right before each attempt. Return to Existing for comparisons. F3 shows a preview at rest and the live attack sector during preparation and contact. The magenta point marks the enemy's feet. A focus ring identifies the selected opponent even during an override. For a stationary target press F4 before the beetle advances. Move the King to vary separation. Use the existing opponent without F4 for threat timing.

Run the mechanical suite from the project root using Godot 4.7.2 stable.

```text
<godot> --headless --path . --script res://tests/checkpoint_b/pass01_check.gd
```

## 3. Experience, scope and comparisons

The player should be able to approach and strike naturally, retreat while watching an opponent, deliberately swing elsewhere and evade where intended. The player should see why an attack missed, recognize the point of commitment and predict when defense returns. Repeated attempts should reveal whether timing and positioning are worth learning without rewards.

| Internal checkpoint | Question | Approved Direction |
|---|---|---|
| B2 — Aiming & Opponent Focus | Can ordinary attacks work without managing aim, and can the player override focus without losing it? | Natural Facing with Optional Precision. Resolve explicit aim → valid selected focus → current intentional movement → last meaningful facing. Toggle a stable selection. Explicit aim temporarily overrides orientation only. Resume valid focus on release. Deliberate release or invalidation clears selection without reacquisition. No contextual enemy orientation, extra reach, damage, eligibility or movement advantage. Separate continuous XZ aim from eight-way presentation. Switching deferred. |
| B3 — Attack Lifecycle & Weight | Does commitment read clearly while the player retains control? | Responsive startup with limited early correction, committed active strike, meaningful recovery. Substantial player movement with a brief active reduction and smooth restoration. Evade can cancel startup before commitment and eligible recovery. Active cannot be canceled or redirected. Ready simultaneous requests favor evade. Short expiring buffer, one attack per press, honest spatial contact, no auto-lunge. Show preparation, swing, contact and impact. |
| B4 — Tactical Evasion | Can the player predict where they will go, when they are protected and when they can act again? | One dedicated press gives one collision-respecting evade with physical displacement and brief protection. Travel follows movement intent independently of attack orientation. Neutral goes backward relative to maintained facing, focused or free. Recovery governs availability. Provide a short expiring defensive buffer. No stamina, perfect-dodge bonus or automatic counterattack. |

**Pass 01.1 experimental device map** — evaluate both input methods on physical devices.

| Action | Keyboard and mouse | Controller |
|---|---|---|
| Move | WASD | Left stick |
| Explicit aim | Hold RMB and point | Right stick |
| Attack | Space, J or LMB | RB / R1 |
| Focus (Toggle or Hold) | Q | LT / L2 |
| Evade | Shift | LB / L1 |
| Interact | E | A |

**Experimental controls** — Space previously evaded in Pass 01. Pass 01.1 assigns it exclusively to attack in this scene. J and Space work without a mouse. The global action map stays historical. Attack aliases pressed together produce one request. Shift and attack together use the existing evade priority.

**Focus comparison** — Toggle uses a press to acquire or release. Hold attempts acquisition once on a fresh Q or LT/L2 press. The trigger engages at 0.55 and rearms at 0.35. The last release clears a combined keyboard and trigger hold immediately, including during aim override or hit-stop. Invalid or lost targets require a fresh gesture. Explicit aim temporarily supersedes a valid held selection. Releasing focus during override prevents later restoration.

**Roll comparison** — The original clip spans the 200 ms travel interval. At 0.80× it takes 250 ms to play through at rest. Only the visual adapter may finish the remaining rotation. Walking, attacking, hurt and defeat take precedence at travel exit. Protection, collision and re-evade timing use the original clocks. This applies to simple dodges and contextual rolls. Spot and backstep keep their own poses.

**Original four comparisons.** Hold Existing, opponent and presentation constant. Change one setting at a time and restore the starting configuration after each pair.

| Setting | Recommended start | Comparison and isolation |
|---|---|---|
| Direction-relative locomotion | Off, ordinary B1 | On, reduce backward travel smoothly by the negative component of normalized move intent against maintained explicit or focus direction. Same factor for equal bearings. Preserve analog magnitude, forward/lateral travel and evade distance. |
| Active movement multiplier | Weighted strike, try 0.70 | Compare 1.00 with approximately 0.60–0.80. This setting is independent of the F9 Weighted movement profile. |
| Hit-stop ticks | 0 | Compare a subtle local pause on confirmed sword contact, initially two physics ticks. Keep contact rules identical. |
| Context-sensitive evasion | Off, simple directional evade | On, test Jason’s mapping below. Keep protection, duration and availability matched where practical. Log any deviation. |

Compare buffer lifetimes near 80–120 ms separately if needed. Begin at 100 ms as a test value. No tuning value or experiment outcome is final.

| Intention | Simple baseline | Context comparison |
|---|---|---|
| Free directional movement | Directional dodge | Roll |
| Forward while aiming | Directional dodge | Roll |
| Backward while aiming | Directional dodge | Backstep |
| Lateral while maintaining facing | Directional dodge | Directional dodge |
| Neutral | Backward dodge | Spot dodge |

**Exclusions.** One existing sword and one training opponent. No other weapons, combos, heavy attacks, stamina, blocking, parrying, perfect-dodge rewards, counters, gold abilities, switching, additional enemies, advanced AI, production animation, elaborate effects, adventure integration, B5–B6, C–D, P008 or First Integrated Playable work. Lateral quicksteps remain deferred. No dependencies, integrations or generalized frameworks.

## 4. Integrated rules for the first playable comparison

The following resolves unspecified behavior for testing. Treat these choices as reversible prototype assumptions. Preserve the approved constraints in §3.

### Direction, selection and control

- Sample movement once per physics tick. Preserve B1’s analog movement even below its 0.35 facing threshold. Use meaningful input for facing and directional evade. Idle starts facing world −Z. Store the last meaningful resolved bearing independently of velocity, sprite, attack and dodge.
- Project the held mouse pointer through the active camera onto the King’s horizontal foot plane. Use the normalized ground offset, never the screen angle. Reject an invalid intersection or near-zero vector. Map the right stick to XZ with a radial deadzone and separate engage/release thresholds. Prefer valid held RMB if both devices aim, then valid stick. An idle cursor never steers. Sample LT as a rising edge with a lower release threshold to rearm.
- Start free with focus available. Validate selection, process the selected focus gesture, then resolve §3 precedence before new actions. Use P007’s live in-tree opponent and 7/9 m limits initially. At exactly 7 m allow acquisition, at exactly 9 m retain. At negligible separation retain selection and last bearing unless valid explicit aim takes precedence. If selection becomes invalid on a toggle tick, clear it and require another press. Revalidate after hits, including defeat, and before using any target reference. No automatic retargeting. Keep the ring for selection and show separately which source directs the next attack.
- A swing starts on the live bearing. For the first half of startup, follow changes within a proposed ±30° total cone about the starting direction, with shortest-angle wrap. Then hold the last corrected heading. Evasion may still cancel throughout startup. At active entry, freeze that heading for the strike. Live orientation continues updating through commitment, recovery and evasion. A focus loss, aim reversal or fresh toggle never bends a committed arc or ongoing displacement. Return to current intent when the action pose ends.

### Order and arbitration

Use integer simulation ticks and half-open intervals. Derive boundaries from cumulative durations at the actual physics rate, using the first tick at or after each boundary. Enter actions at age zero. A boundary belongs to the new phase. Compute eligibility once per tick before movement, then move once, resolve active sword contact, then let the existing enemy resolve against that tick’s protection. Keep that protection sample stable through enemy contact. Verify the ordering in the real scene.

| State at decision time | Attack | Evade | Movement and exit |
|---|---|---|---|
| Ready, still or moving | Start immediately | Start immediately. Wins if both arrive | Ordinary B1 movement until a modifier applies |
| Startup | No second swing | If available, cancel first and enter evade on the same tick | Full control. Clear arc, active eligibility and per-swing hit record atomically on cancel |
| Active, including first tick | No restart | Never interrupt. Only a near-eligible request may wait | Apply chosen strike weight. Move the sector origin with the King, keep direction fixed |
| Attack recovery | Only at recovery end | Initially allow from the last 100 ms inclusive, subject to evade availability | Smoothly restore full mobility over recovery. On cancel remove all attack modifiers immediately |
| Evade displacement | No | No | Fixed intention for the step. End from rest without extra slide |
| Evade recovery | Initially allow once displacement ends | Wait until the next evade-ready tick | Walking and aiming resume immediately. Keep the remaining re-evade lock independent of attacks |
| Defeat, victory or reload | Clear pending actions | Clear pending actions | No further combat starts. Reset clocks, transient input and selection for a fresh attempt |

Keep the historical 200 ms displacement and 700 ms start-to-start interval as initial comparators. This proposes 500 ms of re-evade recovery with walking and attacks available. An attack during this interval does not refresh evasion. A failed evade must never cancel startup. If both inputs are fresh and only attack is legal, start attack and drop the blocked evade. If both are blocked, prefer evade among requests eligible to wait.

**One pending action for both inputs.** Capture non-echo press edges, require release to rearm and coalesce duplicates within one tick. At each decision discard expired requests first. Consider fresh and surviving pending inputs together. Choose executable evade first, then executable attack. Otherwise, a fresh bufferable evade, then a fresh bufferable attack may replace the slot. An impossible request leaves a valid slot and its original deadline intact. Admit only when the next legal opportunity is strictly before expiry. Compute that opportunity including all phase and re-evade restrictions. Never extend the deadline automatically.

Use an input tick counter that continues during local hit-stop. At 60 Hz and 100 ms a press on tick 10 is valid through 15 and expires before arbitration on 16. Include remaining frozen ticks in the eligibility forecast. Capture evasion travel, neutral fallback and contextual classification on the request tick. Carry them through execution even if movement or selection changes. Attacks use live aim at initiation. Consume once and clear all residual intent on a start or cancel. Clear edges and pending input on lost window focus, disconnect, end or restart and require fresh presses. Explicitly verify pending directional, neutral and contextual requests across release and reversal. No held repeats, chained actions or deferred second choice. E/A stays outside combat arbitration. It has no world interaction here. E/A alone never swings and a simultaneous genuine attack still counts once.

### Contact, movement and protection

- Use the existing XZ sector, ground points, inclusive edges and one living, in-tree opponent. Start with P007 geometry, damage and phase durations. Test after movement only while active. Mark a hit once before emitting effects. Do not require focus or add magnetism, enlarged reach or target-directed velocity. Keep visible feet and sector aligned. No interior cover exists in this arena. Obstruction handling in other levels remains open.
- Compute the ordinary B1 velocity toward the analog target. Scale actual travel by the optional retreat factor and the active multiplier, easing the latter back to 1 over recovery. Avoid compounding a multiplier into last tick’s scaled velocity. Preserve ordinary acceleration and reconcile blocked velocity after contact. One body move per live tick. No steering force toward enemies.
- Snapshot normalized intentional travel, or the negative live facing at neutral, on the request tick. Divide displacement across its actual simulation steps. Slide against walls and bodies, with no teleport, layer changes or make-up distance. Initially retain protection at ages [40,160) ms, including when blocked. Age zero is the first displacement tick. P007 increments elapsed before the enemy checks it, so verify and report any one-tick shift from that historical clock. Preserve first-contact strike consumption. Nonlethal damage adds no new interrupt. Defeat terminates actions.
- In the comparison, count focus and explicit aim as maintained facing. Classify once on request. Neutral wins first, otherwise free travel rolls. For maintained facing try dot product ≥ cos 45° forward, ≤ −cos 45° backward, otherwise lateral. Keep the movement vector for non-neutral variants. Try a shorter backstep (initially 70% distance), zero travel for spot and baseline distance for roll/lateral. A roll and simple directional dodge can share travel. Their name alone supplies no evidence of a different feel.

## 5. Technical design and build sequence

**Keep type compatibility and replace action scheduling.** Use a small inherited scene `game/prototypes/checkpoint_b/pass01.tscn` based on `combat_refinement.tscn`. Use typed GDScript for runtime changes within this directory. Keep the reference entry point and its tests unchanged. Verify nested script overrides and exported references first.

| File or responsibility | Bounded change |
|---|---|
| `pass01_king.gd` on `P007/King` | Extend `RefinementKing` for the typed opponent, encounter, visual, health, signals, focus bookkeeping, snap and hysteresis helpers. Own one physics loop. Do not call the inherited physics loop, which polls old bindings, moves and resolves hits. Reuse compatible helpers only. Override start, cancel, direction updates and protection where assumptions differ. Reuse the attack enum and elapsed fields, plus explicit evade travel and readiness deadlines. Derive visual elapsed seconds from the same ticks. |
| `pass01.gd` on the wrapper | Reuse B1 profile selection and F7/F9 behavior. Install exactly one King and beetle adapter. Collect scene-local combat edges and aim axes without changing global InputMap. Reuse movement, interact and retry actions. Own the six comparison settings and the local freeze counter. Display device prompts, actual profile, options and live/committed bearings. |
| `pass01_encounter.gd` on `P007` | Thin P007 encounter override for always-available focus, prompts, result identification and diagnostics. Bypass the F2 mode gate locally, including persisted Mode A. Retain ring, retry, F3, F4, hit sound, health and outcomes. Distinguish selection, override, cancel, miss and protected contact. Do not mislabel results as historical P007 play. |
| `pass01_king_visual.gd` | Extend the B1 adapter for truthful spot/backstep cues. Keep signed accumulated walk, reverse playback, 8° locomotion hysteresis and nearest-action frames. Use restrained pose/tint and ground feedback where a traveling roll would misrepresent the action. Keep fallback cues usable without stock art. |
| `tests/checkpoint_b/pass01_check.gd` | Focused SceneTree checks, synthetic inputs and fixed placements. Split by checkpoint only if needed. No change to historical checks or new framework. |

Replacing the King with an unrelated body would break the typed casts and force encounter, enemy and visual rewiring. Layering input on top of the inherited loop risks two moves, old action edges and hits after cancellation. The proposed single override keeps those dependencies explicit. Verify inherited `toggle_focus()` cannot overwrite a simultaneous manual bearing and inherited `try_attack()` cannot resnapshot the snap. Guard a removed opponent before hit resolution and diagnostics. Keep one authority per timer.

**Hit-stop experiment.** On one confirmed nonterminal sword hit, finish the current tick for both actors. Starting next tick, gate the King, enemy and encounter physics together from the earlier-running wrapper for exactly N ticks. Keep input sampling, expiry, retry and diagnostics running. Hold phase poses, damage eligibility, displacement, protection, cooldown, focus time, enemy telegraph and encounter simulation time. Suspend adapter updates for the hold. Sound, popup and cosmetic tweens may finish independently. During the hold, coalesce focus toggle edges by parity and apply on resume after selection validation. Restore prior processing on exit without clearing F4 hold. No global pause or time scaling. Skip freeze on terminal results, clear it on reload and count stopped ticks separately. Test a same-tick incoming hit so hit-stop cannot rescue the King retroactively.

**Minimum feedback.** F3 shows the effective sector and the opponent’s ground point. Preserve ground-point testing even on apparent sprite overlap. Show live aim independently of the lock ring and committed arc. Use faint preparation, bright damaging sector, recovery fade or removal, a contact flash, sound and hit popup only on contact, and distinct damage/protection and ready cues. Preserve the beetle warning and recovery and keep the HUD clear of the spawn line. Visuals only read gameplay. Local RGS_Dev art and derivatives, including screenshots, must stay uncommitted and out of distributed builds. Use existing fallback and CC0 beetle only. No asset acquisition.

**Internal sequence**

1. Verify Godot 4.7.2 stable and record pre-change evidence. Load the derived scene and verify signal counts, references, F7/F9, F3/F4, retry, fallback and movement parity as the baseline for controls.
2. **B2** — isolate input and focus, implement precedence, continuous cue and swing heading, then the optional retreat factor. Check orientation and movement before weighting.
3. **B3** — introduce phase timing, correction, sector, cancellation, one-slot arbitration, weight and minimum feedback. Exercise the evade handoff with the current displacement path, leaving hit-stop off.
4. **B4** — finish backward neutral travel, boundary clocks, collision, defensive buffering and contextual variants. Repeat B2/B3 with the final handoff.
5. Validate the ordinary loop first, then add isolated hit-stop. Report a blocked experiment if isolation would compromise baseline behavior. Run integrated checks and historical suites, collect the evidence and present one playable review. Internal checkpoints require evidence, without a separate approval cycle for routine fixes.

## 6. Mechanical validation plan

For 01.1 verify Space and J separately, Shift, key repeats, simultaneous aliases and conflicts, Toggle retention, Hold edges and trigger chatter, manual override and release, invalidation, overlapping devices and input reset. Compare movement, protection and cooldown tick by tick at both visual rates. Check the first available attack and movement frames after travel.

Use Godot 4.7.2 stable, record exact version, OS, tick rate, art availability, settings and revision. Test phase edges at the tick before, first eligible tick and next tick. Use fixed stages with the existing held enemy for placement and the live enemy for contact. Capture press, source, selected identity, action age, coordinates, velocity, directions, remaining buffer, protection, hit and cancel counts. Repeat a fixed trace to check determinism.

| Checkpoint | Stimulus and required observable result |
|---|---|
| Baseline | With modifiers off, compare ordinary movement with B1 per tick at rest, partial tilt, diagonals, reversals, release and wall contact. At 60 Hz Existing reaches full speed, stops and reverses in 4/3/8 ticks within B1’s ±1 tick tolerance. Stop distance 0.0667 ±0.03 m. Repeat Balanced 7/4/14 and Weighted 10/5/20. Verify no double movement. |
| B2 precedence | Place the opponent north. Move west, select north, aim east, then release aim, release selection and stop. Expect west → north → east → north → west → west. Without selection move past a nearer threat without turning. Neutral start faces −Z. Check valid same-tick toggle and attack, partial tilt, drift, invalid cursor, stick reset and continuous 30° attacks with a discrete sprite. |
| B2 retention | Test acquisition just inside, at and outside 7 m, retention through 9 m and release beyond. Hold LT and cross trigger noise thresholds. One acquisition per deliberate press. Override during retreat, invalidate by range, death, removal and freed reference during startup, active and evade. No stale target access, forced turn during commitment or reacquisition on return. |
| B3 phase trace | For inherited durations at 60 Hz expect startup ages 0–4, active 5–11, recovery 12–23, ready 24. Exercise the proposed ±30° clamp and correction cutoff. Evade on age 4 cancels with zero later damage, hit cue or freeze, even with a stationary target inside the former arc. On 5 and 11 the strike completes. Age 17 cannot immediately cancel, age 18 can. Distinguish immediate from buffered starts. |
| B3 hit eligibility | Directly test center, origin, ±55°, 1.4 m and just outside each edge beyond epsilon. In-scene test a 30° facing with a target at 90° and 1.2 m. Continuous geometry must miss where a snapped 45° heading would hit. Test behind, dead, out-of-tree, target entering late and repeated overlap. One damage at most. Match arc yaw and health across focused and free runs with identical bearings. |
| Shared arbitration | Ready attack plus evade produces exactly one evade. No delayed attack. Try a blocked evade with legal attack, conflicting buffered requests in both orders, a newer too-early press and a tied blocked pair. Verify §4 outcomes. At 60 Hz, press on 10 and allow on 15 versus 16. Expect one start versus none. Hold for multiple cycles, release/repress, retry, lose focus and disconnect. Verify no phantom starts or attack from E/A, and no double action from Space or RB. |
| B4 displacement | Check free, focused and overridden neutral, opposite movement and aim, diagonal boundary ties and a mid-step reversal. At 60 Hz baseline travels 1.75 m in 12 unobstructed steps within 0.01 m. Verify zero residual slide, wall, oblique corner and live body blocking. Spot stays put. Backstep and roll follow their configured distances. No collider bypass during protection. |
| B4 defense | At 60 Hz probe fresh strikes at ages 2, 3, 9 and 10. Expect damage, protection, protection and damage. A prolonged protected strike cannot hit later. Test a genuine spatial miss separately. Walking/attack resume at 12. Re-evade at 41 is blocked or pending and 42 is legal. Verify cooldown survives an intervening attack, held input never repeats and a fresh near-boundary press fires once. |
| Experiments | Vary each comparison independently and record the other settings. Match aim/focus retreat speed for equal directions. Compare steady 5 m/s travel at 0.70 versus 1.00 for 3.5 versus 5 m/s active speed and monotone restoration under steady input. Check no movement from rest without intent. Context changes only chosen displacement and cues. Compare zero and N stopped ticks on hit, miss, cancellation, final hit and retry. Confirm no extra contact, time advance or buffer extension during the hold. |
| Presentation and integration | Compare gameplay traces at 0°, 8° and 20° hysteresis with display differences, across F7 and absent art. Check wraparound, walk phase through changes of speed and reversed playback, attack/roll frames, marker versus arc, health, defeat and retry. Retain options after reload, clear action state, and load historical scenes afterward with original mode and mappings intact. Report art-dependent skips separately. |

### Regression accounting

Before changes and after integration, run the documented P003–P007, E1 and B1 headless suites sequentially with the same executable and conditions. Add the Pass 01 check once it exists. Keep the P007 combat diagnostic report-only if used. Record totals, exact failed assertions, warnings, skips and exit codes for every run. Compare the same named checks and inputs, including unchanged historical bindings. Do not relax the historical parity suites to make intentional differences pass.

**P006 issue to investigate separately.** In `tests/p006_regression.gd` lines 590–596 the test departs with a sword, teleports to the east chest, waits two steps and simulates Space. It jointly requires exactly one swing, a broken chest, no extraction and no merchant encounter. `game/prototypes/p006/sword.gd` polls `attack` in physics and queries a facing-offset sphere. The assertion alone cannot isolate a missed input, a spatial miss or a different failed condition.

E1 asset suitability §26 records two failures in eight Windows runs. B1 §13.1 records three of three on the branch and three of three on clean main without B1. Its suite was 782 passes and one failure, P006 160/161. These are historical results. Cause remains unknown. Use three paired P006 runs per revision under matching conditions and retain every outcome. An identical failure has precedent. A new assertion, consistent change in reproduction or other difference needs investigation. If only the candidate fails, report attribution unresolved pending comparison. Never hide a failed run behind a passing retry. No P006 repairs, suppression or changed expectations here.

## 7. Human review and acceptance

### Pass 01.1 paired trials

Use the settings in §2. Record the tester, hardware, settings, attempts and any surprise before explaining the expected result.

1. **Keyboard only.** Walk with WASD. Try Space and J separately while circling. Use Q to face the beetle while retreating. Evade with Shift. Try Shift and attack together. Record accidental actions and which hand position feels easiest.
2. **Keyboard and mouse.** Move independently of held RMB aim, attack with LMB, then try Space while aiming. Release RMB to resume a valid focus. Try Q and Shift together while moving diagonally.
3. **Controller manual aim.** Start free. Use both sticks while pressing RB/R1 to attack and LB/L1 to evade. Check whether the aim returns to movement when the right stick centers.
4. **Toggle.** Tap LT/L2 and release. Strafe and evade, override with the right stick, center it, then tap the trigger to release. Repeat with Q and RMB.
5. **Hold.** Hold LT/L2 while strafing. Try LB/L1 with the trigger held. Record grip changes, unintended releases or missed evades. Override with the stick and center it. Repeat while releasing the trigger first. With F4 holding the enemy, leave focus range and return while still holding. Verify a fresh press is needed. Repeat using Q, RMB and Shift.
6. **Roll rotation.** Use the same direction and focus gesture at 1.00 and 0.80. First stop after evading, then move immediately and try a late buffered attack on separate attempts. Compare rotation, pose changes, perceived control and physical travel separately. Check a wall and a live incoming attack.

### Integrated review

Run one consolidated review with Quon and Jason. Record tester, physical device/model, window mode, profile, presentation/fallback, configuration, order and attempt count. Use keyboard/mouse and a physical controller. Start on Existing with the §3 settings. Observe an uncoached attempt before explaining controls. Then use a fixed setup for paired attempts, alternating which variant goes first. Repeat unclear cases and distinguish observed events from player explanations.

1. **Approach and retreat.** Circle, stop, strike freely, deliberately miss, retreat-attack with focus, override toward empty space and release. Cross the focus limit and return. Ask where the next strike will land and whether focus feels necessary.
2. **Commit and escape.** With F3 diagnostics and F4 hold, place the enemy foot point just inside and outside the reach and angle limits. Try a visible sprite overlap with the point outside. Compare the player’s call before impact to actual damage. Keep reach unchanged and record misleading misses. Correct early, turn late and attempt evades just before, during and after commitment. Try simultaneous presses and held inputs. Ask when the player expected control back. Compare deliberate spacing with repeated presses against the same enemy.
3. **Defend.** Evade forward, sideways, diagonally, backward and at neutral with and without maintained aim. Repeat near a wall and enemy body. Ask the player to distinguish a spatial miss, protected contact and an unprotected hit, then predict the next available evade.
4. **Compare one change at a time.** Pair ordinary and slower backward travel under both aim sources, weighted and full motion, hit-stop off/on, then simple and contextual evade. Record unintended movement, dropped or stale actions, misses, damage, timing errors and preferences with reasons. Check if spot/backstep choices surprise the player. Separate cue problems from displacement problems.
5. **Device and presentation.** Sustain both sticks with RB/LB and toggle LT. Check drift, return to neutral, accidental trigger repeats, hand strain and reconnect. Try RMB plus LMB, WASD plus Q/Space and cursor near the feet. Inspect feet, arcs, enemy warning, impact sound, walk cadence and HUD overlap. Ask whether another attempt would be worthwhile without loot.

**Technical completion** requires loadable scenes, the checkpoint expectations above, no unexplained new regression or parser/runtime error, honest reporting of baseline failures and skips, and preserved historical fixtures. Missing stock coverage stays explicitly unverified until checked locally.

**Creative acceptance** requires human review on both device families. Quon and Jason should be able to predict direction, commitment, contact and recovery, deliberately reposition under pressure and judge responsiveness, readability, enjoyment and depth. Record disagreements and blocking examples. Separate accept, iterate or defer decisions for the baseline and each comparison. A technical pass cannot decide feel or promote experiments.

**Completion report** must identify source and candidate revisions or working diff, changed files, choices and deviations, effective values and control map, exact validation commands and environment, checkpoint results, paired regression outcomes, limitations, open issues and a reproducible F6 playtest handoff. Distinguish human observations already obtained from review still required. Record no hypothetical findings.

## 8. Decision boundaries and risks

| Human review item | Recommended initial resolution and tradeoff |
|---|---|
| How much forgiveness should direction and cancellation allow? | Trial the early cone and last-100-ms recovery cancel. Enough correction may help approach attacks, but late turns can make the preview unreliable. Keep active immutable. |
| Which buffered intention should win? | Preserve a valid request on impossible input. Prefer legal evasion. An early escape direction survives a movement release, so check whether the player expected a last-moment reversal instead. |
| How much risk should remain after evading? | Allow attack after displacement while delaying the next evade. Compare predictability and repeated pressure before introducing any extra lockout. |
| What counts as a readable hit or contextual step? | Start with foot-point contact and simple cues. Large sprite overlap may still look like a hit. Separate a presentation limitation from a request to change geometry, add assets or expand scope. |
| Can the baseline be promoted? | Only after physical play and explicit human acceptance. Numerical candidates, device mapping, experiment selection and any change to approved direction remain human-owned. |

Routine engineering covers typed field names, tick conversion, isolated input sampling, tolerances for float comparisons, node wiring, test fixtures and debugging within the approved plan. Surface material deviations in behavior or scope. Avoid blocking on routine implementation details. This assignment confers no permanent architecture or final tuning approval.

**Deferred engineering observation — multiple controllers (2026-12-24):** `pass01.gd` (inherited by `pass02.gd`) tracks a single scalar `_pad_id` and shared right-stick/left-trigger state across all joypad devices. When multiple controllers or background virtual joysticks are connected simultaneously, button or axis events from a second device overwrite `_pad_id`, `_stick` or `_trigger_down`, which can interfere with manual aim, Hold-focus hysteresis or disconnect cleanup. Recorded for future input maintenance; no controller redesign is implemented in Checkpoint B.
