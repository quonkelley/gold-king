# Checkpoint B • Pass 02 — Enemy Interaction & Integrated Duel

**22 December 2026 · Accepted working single-opponent baseline.** Quon played Pass 02.2, reported that combat feels good and approved the combined prototype. See the [Decision Log](../GOLDKING_DECISION_LOG.md) and [Prototype Log](../GOLDKING_PROTOTYPE_LOG.md). The five review amendments and *GoldKing — The Science and Art of Satisfying Combat* informed the comparisons. Quon and Jason retain authority over final tuning and production decisions.

Can a player tell when a sword hit lands, predict whether the beetle can still retaliate and choose between early pressure and evading to punish recovery? Does visible roll timing convey weight without delaying control? Will either tester choose another attempt with no reward?

## Pass 02.2 • Accepted working duel (22 December 2026)

### Reproduce the baseline

Use Godot 4.7.2 at 60 Hz. Run `game/prototypes/checkpoint_b/pass02.tscn` with F6 and leave the Inspector unchanged. F5 opens P006. R or Back retries. Use a separately licensed local King installation per [assets_local](../../assets_local/README.md) to see the roll. The fallback supports gameplay without those frames.

| Objective | Effective setting in the accepted duel | Comparisons and limits |
|---|---|---|
| B1 • preserve movement and stable presentation | Existing 5 m/s, acceleration 80 and braking 120 m/s², continuous bearing, 8° display hysteresis and accumulated walk phase | Existing was accepted at B1. Balanced and Weighted remain B1 comparisons. |
| B2 • make precision optional | Manual aim overrides valid Hold focus, then movement and retained facing. Focus acquires within 7 m and releases beyond 9 m. Normal travel. | Toggle and reduced backward speed were compared. No automated replacement or switching. |
| B3 • commit the swing without losing control | 1.40 m, 110°, early correction up to 30°, active ages 5–11, mobility 70% while active, recovery cancel from swing age 18, next swing at 24. Six input ticks of buffering. | Full active speed and local stop were comparison settings. Startup can yield to evasion. Active direction stays fixed. |
| B4 • evade and counter | Simple directional evade or backward at neutral, 1.75 m over 12 ticks, protected ages 3–9, next evade at 42. Slow Center affects poses only. | Contextual spot and backstep, Control and Redistributed remain comparisons. A follow-up may cut the landing short. |
| B5 • distinguish damage from cancellation | Coordinated swing and impact audio, spark, visual recoil, hit pose and flash. Early Only interruption, protected tracking until strike entry. Stop off. | Existing feedback, individual cue switches, interruption disabled and 3/4/5 stop ticks were investigated. Highlights are temporary. |
| B6 • judge one reward-free encounter | Quiet, three King hearts, five-hit beetle, two hearts per confirmed strike. See timing below. | Developer diagnostics remain optional. One tester’s acceptance does not establish wider balance or replay motivation. |

The root pins live settings even when the inherited Pass 01.1 comparison differs. See [Pass 01](checkpoint_b_pass01_player_combat_control_expression.md) for historical inputs and comparisons. These values reproduce the build. They remain provisional.

**Human finding.** Quon rejected 02.1 on difficulty. The step added personality, but repeated attacks still won and evasion felt unnecessary. Keep Slow Center and the temporary attack highlights. The question is whether the beetle can now punish ignored attacks while both interruption into evasion and walking out to counter remain practical.

**Short trial.** Open `game/prototypes/checkpoint_b/pass02.tscn`, press F6 and leave the Inspector alone. Try one duel without coaching. Retry with R or Back and compare attacking through the warning with avoiding the strike and returning a hit. Ask what caused each hit, whether there was time to respond, and whether the player wants another try.

**One provisional tuning.** The scene overrides the inherited enemy. The Pass 02 enemy script owns interrupted recovery. All times use 60 Hz, with W0 marking entry into windup.

| Parameter | Pass 02.1 | Pass 02.2 |
|---|---:|---:|
| Delay and approach speed | 60 ticks, 3 m/s | 27 ticks, 4.5 m/s |
| Trigger | 1.50 m | 1.65 m |
| Direction lock and strike entry | W15, W30 | W12, W24 |
| Active strike | 9 ticks | 9 ticks |
| Ordinary and interrupted recovery | 36 and 12 ticks | 18 and 6 ticks |
| Sword hits to defeat and hearts dealt | 3 and 1 | 5 and 2 |

Early damage can cancel through projected W11. W12 locks direction and shows the amber strip. Repeat protection lasts until a genuine strike begins. The King still acts first on W24. A living beetle steps up to 0.30 m on W24–29 along the lock. The same 1.8 m, 90° sector follows the body and spends its one outcome on contact. Ordinary recovery runs W33–50. Player timing, movement, Quiet, Coordinated feedback, Hold, Slow Center and zero stop are unchanged.

**Evidence and limits.** The King lost 75 of 81 scripted repeated-attack duels, including every stationary and delayed-approach trial. The six wins cost two hearts each. Both a timed roll route and a walking withdrawal route won with full health. Pure sideways movement was unreliable at intermediate distances. See the [Prototype Log](../GOLDKING_PROTOTYPE_LOG.md) for timings and sample limits. Broader challenge, fairness and readability remain open beyond Quon’s acceptance. The earlier trials and comparisons below are historical.

## Pass 02.1 • Beetle pressure (22 December 2026)

Quon authorized one final local refinement before Checkpoint B creative review. Use the existing Pass 02 scene with Quiet, Coordinated, Early Only, Hold, Slow Center, stop off and all six cues on. Existing movement, normal travel, 70% active mobility and simple evasion stay pinned. The earlier comparisons below remain available. No new selector or balance profile was added.

**Short trial.** Run F6 and try to repeat the previous damage-free win. Retry with R or Back. Try leaving late, then sidestep or roll as the beetle commits and return during recovery. Record movement, focus, attack rhythm, hearts lost and whether the warning predicted the contact. Keep the same device and settings. Allow an independent first attempt before explaining the rule.

**Provisional step.** At direction lock a pale amber strip previews the maximum extra area swept by the leading arc. During the live strike the original 1.8 m, 90° sector follows the beetle. The body attempts 0.05 m along its locked ground direction before each contact test on W30–W35. Six unobstructed steps cover 0.30 m over 100 ms at 60 Hz. The last three strike ticks stay in place. The first obstruction ends travel without sliding or saving distance. The preview is an upper bound, including when a body or wall limits travel. The old sprite-only forward offset is disabled here.

One strike still has one outcome. Preserve early cancellation, resistance, telegraph timing, player-first lethal ordering and the ordinary recovery opening. A late first sword contact can put the killing hit before retaliation. See [prototype evidence](../GOLDKING_PROTOTYPE_LOG.md) for the distinction between timing and spacing. Human review determines whether the risk is credible while the opponent remains approachable.

## Original B6 review • First attempt

Run `res://game/prototypes/checkpoint_b/pass02.tscn` with F6 in Godot 4.7.2. F5 still runs P006. For an independent first attempt, give both testers the saved Quiet candidate before sharing any rules or comparison notes. Ask them to play one duel however they like. Observe without coaching. Keep any local art or captures on that machine under [the asset restrictions](../../assets_local/README.md).

**Evaluator only, after first attempts.** WASD or left stick moves. Space, J, left click or RB attacks. Shift or LB evades. Q or LT selects a target. Hold right mouse or use the right stick to aim manually. R or Back retries the saved condition. Keep keyboard-only and physical controller sessions separate. Manual mouse aim is optional.

Stop with F8. In the Scene dock select **Pass02**. Use the following root Inspector groups, save with Ctrl+S, then F6. Retry reloads saved values. Use Pass 02 controls even if the editor lists inherited Pass 01 exports.

| Inspector group | Control | Initial value | Comparison |
|---|---|---|---|
| Pass 02 Trial | Presentation | Quiet | Developer shows settings, F3 details, F4 enemy hold and F7 art switch |
| Pass 02 Trial | Feedback | Coordinated | Existing |
| Pass 02 Trial | Interruption | Early Only | Disabled |
| Pass 02 Trial | Stop Ticks | Off | 3, 4 or 5 ticks |
| Pass 02 Trial | Roll Timing | Slow Center | Control (0.80×), Redistributed |
| Pass 02 Trial | Focus Gesture | Hold | Toggle |
| Coordinated Cues | Swing Audio, Impact Audio, Spark, Recoil, Hit Pose, Flash | All enabled | Disable one cue per pair |

Quiet suppresses comparison labels, diagnostic points, floating messages, developer keys and control coaching. Preserve the health display, target and attack cues, result and retry. Existing movement is pinned even after a prior F9 selection. Stock art is requested in Quiet. Missing local King art uses the placeholder and cannot establish roll readability. Confirm stock availability in Developer before a roll session. Restore the saved candidate before the next tester.

## Original B5 review • Controlled comparisons

1. **Recognition.** Start with stop off, interruption disabled and roll Control. Compare Existing with Coordinated. Keep the same quiet HUD. If recognition improves, remove one cue at a time before adding anything. A real active swing emits a 118 ms whoosh. Confirmed damage can emit an 88 ms impact and a five-stroke burst near the beetle's near side. A nonterminal hit can add four ticks of flash, five ticks of pose accent and up to 0.06 m of sprite-only give over six ticks. The threat pose and sector take priority. Death gets one impact and the defeat pose with no pause or ordinary recoil.
2. **Counterplay.** Hold feedback constant and compare Disabled with Early Only at zero stop. Faint warm tracking follows the King. Cool blue tracking follows the King while protected against another cancellation. Red commitment locks direction. Bright strike can deal damage. Settling exposes the opening. A cancellation removes the sector and shows a short hurt pose. Ask whether a hit meant the beetle could still attack.
3. **Impact timing.** With all other settings fixed compare 0, 3, 4 and 5 ticks at 60 Hz (0, 50, 67, 83 ms). Local stop begins after both actors finish the contact step. Action ages, active cues and encounter time hold together. Input sampling and the six-input-tick buffer continue. A press with a predicted wait of six or more ticks is too early. Test holding, releasing, retrying and changing aim.
4. **Roll weight.** Compare Control, Redistributed and Slow Center at rest, during movement, against a wall and with a buffered attack. The side-view clip compresses around frames 1–2, turns through 3–9 and catches the landing at 10. Redistributed reaches 10 during travel. Slow Center spreads six central frame advances across nine ticks (about 0.62×), compressing the entry and reserving the last three poses for an interruptible tail. Movement, attacks, hurt or defeat can cut the tail. Watch for a jump at entry or a missing landing. A pose sampled on a physics tick is not guaranteed a rendered frame.

Alternate order within a device. Quon can try A then B, Jason B then A. Use 0/3/5/4 and 4/5/3/0 for the stop sweep. Reverse the three roll conditions for the second tester. Change only one value per pair. Compare the integrated candidate again, then explicitly offer to stop. Record unsolicited replays separately from requested repetitions.

| Tester, device, grip | Settings and order | Intended action | Observed hit and retaliation | Tester's explanation and missed inputs | Roll landing | Voluntary replay and changed approach |
|---|---|---|---|---|---|---|
| | | | | | | |

Keep observations, player reports and interpretation separate. Record independent discovery of both approaches before explaining the rule. Retain only improvements in recognition and intentional choices that preserve control. Revise if a flinch implies safety, pressure erases retaliation, passive waiting dominates, players perceive lag or landing repeatedly misleads them. Effect preference alone cannot establish duel enjoyment. Two testers supply qualitative evidence.

## Original Pass 02 mechanics and ownership

The starting revision was `8b1b7fdd5c44668168502c1328fac771727771b8` plus the reviewed Pass 01.1 working files. Local documentation checkpoint `691d4f1` (originally `4a50121` before local identity rewrite) and playable checkpoint `11b0331` (originally `a88dc09`) preserve them. Pass 02 inherits [Pass 01.1](checkpoint_b_pass01_player_combat_control_expression.md). Preserve P007, E1, B1, Pass 01.1, the global bindings and all previous tests.

- The root owns settings and the inherited freeze coordinator. The King adds an active transition and developer contact samples. The encounter confirms each damage event from enemy health change. The feedback node generates temporary mono PCM and a directional burst. Both visual adapters read simulation state.
- The enemy remains a three-hit beetle. Windup starts at W0 at up to 1.50 m. Sword reach is 1.40 m. The King moves first and can hit at attack ages 5–11. Developer diagnostics report distance, phase and contact. A stationary attempt at the trigger edge can miss. Human intent must be reported separately.
- Resolve early damage on the beetle's advancing update with projected time strictly before the 0.25 s lock. W14 can cancel. W15 locks. W30 permits a living beetle to strike. Interruption consumes eligibility until an actual strike begins. Its stationary recovery lasts 12 ticks. The regular strike lasts 9 ticks followed by 36 ticks of recovery. No recovery reset on damage. No change to direction lock, damage, reach or action cadence.
- Keep Existing 5/80/120, normal travel, 70% active mobility, simple evade and optional precision. Roll travel begins immediately and covers 1.75 m in 12 unobstructed ticks. Protection covers ages 3–9. Normal movement and attack can return at 12, with evade ready at 42.

## Mechanical verification

Run sequentially with Godot 4.7.2 from the project root. Use the P003–P007 regression commands in [AGENTS.md](../../AGENTS.md) at real time and E1 and B1 with `--fixed-fps 60`. Repeat P006 three times per comparison, retaining every result for the intermittent Space/sword/chest check. Keep accelerated diagnostic repeats separate.

```text
<godot> --version
<godot> --headless --path . --import
<godot> --headless --path . --quit-after 180 res://game/prototypes/checkpoint_b/pass02.tscn
<godot> --headless --path . --quit-after 180 res://game/prototypes/checkpoint_b/pass01.tscn
<godot> --headless --path . --script res://tests/checkpoint_b/pass01_check.gd
<godot> --headless --path . --script res://tests/checkpoint_b/pass02_check.gd
```

First run unchanged Pass 01 tests on the actual saved scene. Historically, Pass 01.1 at the start of 02.1 used Hold/1.00×/zero stop (differing from the two ticks at checkpoint `11b0331`, originally `a88dc09`), requiring an isolated Toggle/0.80×/zero-stop copy to match earlier test assumptions. Final engineering closeout (`c2f5d36`) isolated `tests/checkpoint_b/pass01_check.gd` so the standard Pass 01 command explicitly pins historical comparison defaults in `fresh()` while separately verifying the committed saved scene defaults (`Hold`, `1.00×`, two stop ticks) via `fresh_saved()`. Preserve the original scenes and assertions. Count each suite once per total. Distinguish failures from warnings and missing-art skips.

The Pass 02 suite keeps 02.1 timing and health assertions in an in-memory fixture. Retry reloads the actual saved scene. The live 02.2 checks independently exercise spawn, projected lock, interruption, impact, cues, collision, lethal order and input routes. LIVE rows list sword contacts, incoming hits and recovery counters from tick zero. INPUT rows use T0 for contact, a for action age and separate attack and evade trials. EXPIRY rows explicitly seed a pending request because ordinary active contact is too early to buffer a follow-up. ROLL rows show pose indices followed by the clip that takes over.

Leave Pass 02 unstaged for local review. No publication, integration, additional opponents or weapons, progression, camera effects, physical recoil, generalized stagger, buffer redesign, mechanical evade changes or P006 repair. Prototype acceptance is recorded above. Production decisions and integration remain open.
