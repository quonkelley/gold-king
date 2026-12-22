# GoldKing — Combat Controls & Interaction Model

**Version:** 0.1 (status update 2026-12-21)\
**Date:** 2026-12-02; revised 2026-12-03 and 2026-12-21\
**Status:** Working design reference — mixed Approved Direction, leading candidates, Strong Recommendations, Experimental Ideas, Prototype Assumptions and Open Questions. Twelve high-level combat directions approved by Quon are recorded in `GOLDKING_DECISION_LOG.md` (five dated 2026-12-02, seven dated 2026-12-03) and Gameplay Foundation §9 (§13). No new Established Canon, finalized combat implementation, feature specification, prototype ID or First Integrated Playable (FIP) scope is established here.  
**Repository location:** `docs/working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md`  
**Provenance:** GoldKing — First Integrated Playable / Creative Director conversation, including the Combat Controls & Interaction Model investigation and the December 2 and December 3 creative-direction consolidations, following the November 27 Expressive Adventure Combat approval. The December 3 revision integrates the approved temporary brief `GOLDKING_COMBAT_INTERACTION_CONSOLIDATION_2026-12-03.md`, which is not retained as a separate project document. Dates below distinguish consolidation dates from historical source dates; individual conversational approval timestamps are not independently established and no separate approval by Jason is inferred.

## 1. Authority, purpose and boundaries

**Status update (2026-12-22)** — Quon accepted the [Pass 02.2 duel](../features/checkpoint_b_pass02_enemy_interaction_integrated_duel.md) as the working single-opponent baseline. See §13.7. Earlier statuses are dated. This reference and *The Science and Art of Satisfying Combat* inform experiments only.

**Status update (2026-12-21)** — For Checkpoint B Pass 01, read earlier candidate statuses with §13.6 and the [Decision Log](../GOLDKING_DECISION_LOG.md). This working reference grants no implementation authority.

This reference preserves the reasoning behind the current combat direction, identifies candidate interactions, and guides the next bounded design and gameplay evaluations. It is a companion to, not a replacement for, the governing documents.

Source priority:

1. Current explicit instructions from Quon or Jason.
2. `GOLDKING_CONTEXT.md` — Established Canon and narrative guardrails.
3. `GOLDKING_DECISION_LOG.md` — decision status; `GOLDKING_GAMEPLAY_FOUNDATION.md` — current gameplay direction, especially §§1, 4–5, 7–9 and 11.
4. `GOLDKING_PROTOTYPE_LOG.md` — observed P001–P007 evidence and limitations.
5. Working references, supporting research and new recommendations.

Additional references: `GOLDKING_EARLY_ADVENTURES_WORKING_v0.2.md` (Adventure 01 and optional FIP candidate); `GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` (treasure and discovery, especially §§13–15); `GOLDKING_ART_DIRECTION_WORKING_v0.1.md` (exploratory character and acting direction, especially §§4–10); `GoldKing_Phase3_Research_Application_Working_Reference.md`; `../research/GoldKing_Efficient_Game_Asset_Production_and_Animation_Pipeline_Research_v1.0.md` (v1.0, research date 2026-11-28); and the *First Integrated Playable | Creative Direction Consolidation & Development Resumption* handoff. The asset report is supporting research only; its project-status snapshot reflects 2026-11-28 and does not override the current Decision Log, Gameplay Foundation or explicit human decisions.

### Reading key

- **[Approved — recorded]**: already documented Approved Direction.
- **[Approved — recorded 2026-12-02]**: high-level direction approved in the Creative Director conversation and recorded in the Decision Log and Gameplay Foundation §9 on 2026-12-02. These approvals do not validate mechanics.
- **[Approved — recorded 2026-12-03]**: high-level direction approved in the Creative Director conversation and recorded in the Decision Log and Gameplay Foundation §9 on 2026-12-03 (the hybrid evasion discussion took place 2026-12-02). These approvals do not validate mechanics.
- **[Preferred]** / **[Leading candidate]**: stated design preference or leading candidate mechanic, not a formal approval status.
- **[Recommendation]**: Strong Recommendation, not yet approved.
- **[Experimental]**: candidate implementation or design example; not authorized to build.
- **[Prototype]**: existing tested or explicitly provisional implementation, with its evidence limitations.
- **[Open]**: unresolved. Recommended deferrals are not formal Deferred or Rejected decisions unless separately approved.

**Source synchronization note (2026-12-02):** The supplied Decision Log and Gameplay Foundation were last updated December 1 and still classify the November 27 Combat Controls & Interaction Model investigation as unapproved. Five later high-level conversational approvals need consolidation (§13). This is a status synchronization gap, not a rejection of earlier documentation or a reason to rewrite P007. The handoff reports repository main commit `877edfb`; the live repository has not been independently checked.

**Consolidation update (2026-12-02):** The five directions in §13.1 are now recorded in `GOLDKING_DECISION_LOG.md` (five entries dated 2026-12-02, with dated status clarifications on the 2026-11-15, 2026-11-17 and 2026-11-27 entries) and summarized in Gameplay Foundation §9. The synchronization gap described above is closed; the note is retained as history. No other status in this reference changed.

**Consolidation update (2026-12-03):** Seven further high-level directions (§13.1) are recorded in `GOLDKING_DECISION_LOG.md` (seven entries dated 2026-12-03, with dated status clarifications on the 2026-11-15, 2026-11-17, 2026-11-27 and 2026-12-02 *Responsive Tactical Evasion* entries) and summarized in Gameplay Foundation §9. Sections 5–10 and 12–13 were updated: where an earlier label below said **[Preferred]** or **[Leading candidate]** for a principle now approved, a dated status note follows it and the original wording is retained. Leading candidate mechanics, controls and evaluation checkpoints added on this date remain unapproved.

**Production boundary:** P001–P007 concluded on November 17. Planning a First Integrated Playable is approved; its scope, specification, architecture, art requirements and implementation are not. This reference does not authorize implementation, purchases, asset installation, a permanent animation pipeline, a new prototype or a change to narrative canon.

## 2. Expressive Adventure Combat philosophy

**[Approved — recorded, November 27]** GoldKing pursues Expressive Adventure Combat:

- Control before complexity.
- Responsive, dependable movement and defense.
- Tactical positioning, timing and readable encounters.
- Weapons should eventually create substantially different playstyles, not merely numerical upgrades.
- Creatures behave in ways that reflect their identities, motivations and environments.
- Increasing wealth contributes to power while potentially attracting external danger.
- Combat is enjoyable independently of loot and progression rewards.

**[Approved — recorded]** Fortune Builder and Treasure Hunter are the primary player fantasies. Adventurer is a major supporting fantasy; Collector is a supporting pleasure. Combat is a substantial part of the adventure, but not the sole route to wealth or the entire experience. The world uses connected exploratory spaces, fully 3D environments, stylized 2D primary characters and a controlled elevated camera.

**[Approved — recorded 2026-12-02]** Combat should be skillful rather than shallow button-mashing: approachable controls, meaningful tactical decisions, a balance of offensive and defensive opportunities, and fluid movement with brief weighted strikes. Serious combat design does not require fighting-game-level command complexity, constant high difficulty or punishing every aggressive action. See §13 for approval boundaries.

**[Recommendation]** The ideal result is that new players enjoy controlling the King quickly, while experienced players make familiar encounters look effortless through learned mastery. High-quality equipment and wealth-driven power must still matter; player skill is not a reason to diminish GoldKing's fortune-building fantasy. A powerful King may win quickly and legitimately.

## 3. P007 evidence and limitations

Source: Prototype Log, P007 §§12–20, including the November 16 baseline and November 17 Iteration 1 closeout. Outcome **Iterate**, concluded November 17, 2026. One developer tester (Quon); no independent external testers.

### 3.1 Historical configuration — not proposed production tuning

| Parameter | P007 baseline [Prototype] |
|---|---|
| Sword | 110° arc, 1.4 m reach |
| Attack phases | 0.08 s windup, 0.12 s active, 0.20 s recovery |
| Dodge cancellation | Last 0.10 s of attack recovery |
| Dodge | 1.75 m over 0.20 s; invulnerability from 0.04–0.16 s; cooldown 0.70 s from dodge start |
| Facing | Eight-direction movement-based facing; direction snapshotted at attack start |
| Iteration 1 focus | Optional single-opponent toggle; acquire within 7 m, release beyond 9 m or on specified invalidation/manual release; no movement toward target |
| Opponent | One Training Enemy, fixed arena, fixed behavior; not a Glimmer production design |

### 3.2 Human evidence

| Baseline dimension | Rating |
|---|---:|
| Overall combat enjoyment | 3/5 |
| Sword responsiveness | 3/5 |
| Attack direction and accuracy | 2/5 |
| Dodge feel | 2/5 |
| Enemy attack readability | 2/5 |
| Desire to fight again | 2/5 |

Movement-derived facing made attacks awkward, caused the King to turn away when retreating and sometimes led the player to run past the opponent. In Iteration 1, the facing source changed from movement to optional opponent focus; eight-direction precision, sword geometry/timing, dodge, enemy and arena were held constant. Quon strongly preferred the focused mode and reported greater control, engagement and a sense of confrontation. No new numerical ratings, attempt counts, encounter outputs or order of play were recorded for that comparison.

Quon attributed low dodge-feel and enemy-readability scores substantially to limited presentation. This is a developer interpretation, not an isolated causal test. Better poses, audio and effects may help; mechanical weaknesses remain possible.

### 3.3 Technical evidence and unresolved issues

- The closeout rerun (`2ef4674`, Godot 4.7.2) reported 696 regression checks passed / 0 failed across P003–P007. Pre-existing P004 cleanup warnings were not investigated. This verifies mechanics, not fun or control feel.
- Near the 22.5° facing boundary, the snapped swing and cue can visibly point beside an opponent.
- A neutral focused dodge follows facing toward the enemy and can stop against its body. This was an intentional A/B constraint, not a preferred final behavior or independently rated defect.
- Ground-point hit testing can miss despite apparent overlap between visible sprite and sword arc.
- Focus marker/HUD overlap and limited placeholders constrain readability.
- Physical gamepad RB, some live-window keyboard input and editor embedded view were not independently verified by the implementation agent. Quon's report did not identify physical-input problems, but is not equivalent to systematic verification.
- The scripted spam diagnostic's quick win at starting tuning is an unresolved balance question, not evidence that all future combat will be shallow.

**Conclusion:** Medium confidence that opponent-focused facing improved this developer's perceived control and engagement compared with movement-based facing. Low confidence in permanent targeting, overall combat enjoyment, balance, dodge feel and enemy readability. Multi-enemy interactions remain untested. No further isolated P007 iteration is scheduled. Preserve all historical findings and values as evidence; do not silently update or promote them.

## 4. Skill-based combat foundations

**[Approved — recorded 2026-12-02]** Reward skill through spacing, timing, positioning, enemy knowledge and tactical decision-making. Players should be able to improve through how they fight, not just by acquiring equipment or repeatedly issuing attacks.

| Skill | Intended player learning | Candidate expression [Recommendation] |
|---|---|---|
| Spacing | Understand effective reach and safe distances | Truthful weapon reach and enemy attack coverage |
| Timing | Recognize openings and commitment | Readable startup, strike, recovery and opportunities to respond |
| Positioning | Move to useful angles and manage multiple threats | Directional control, evade directions, environment and opponent placement |
| Enemy knowledge | Understand behaviors and threat signals | Different readable attack patterns and creature motivations |
| Decisions | Choose offense, defense, retreat or an intentional risk | More than one sensible response to a situation |

**[Approved — recorded 2026-12-02]** Pursue a balance of dodge-and-punish and skillful offensive pressure, including opportunities to interrupt where appropriate. Dodge-and-punish is the preferred starting interaction to investigate, not a mandatory rhythm for every encounter. Do not make players wait passively for a prescribed opening if skillful aggression could be a valid approach.

**[Recommendation]** Begin with reliable movement, one satisfying melee attack and one dependable dodge. Use opponent behavior to create tactical decisions before adding more player verbs. Compare informed aggression to indiscriminate attack-spamming; do not confuse fast, deliberate inputs with mashing. If a skilled aggressive player consistently wins, that can be desirable.

**[Recommendation to defer]** Complex combo trees, fighting-game command inputs, stamina, blocking/parrying, perfect-dodge rewards and extra defensive resources are not required for the initial baseline. Reconsider a specific mechanic only when play reveals an important missing tactical layer. None is formally rejected or permanently deferred by this reference.

The preceding combat workshop drew on design-practice articles concerning spacing, timing, attack anatomy, readability and group pressure. These are supporting heuristics, not empirical validation of GoldKing. The Research-to-Design reference (§§3–8) supplies the established working evaluation method; recorded prototype evidence remains stronger than design commentary.

## 5. Free-directional combat and opponent focus

**[Preferred]** Fluid, free-directional combat is the foundation, with deliberate optional opponent focus when the player wants a more committed confrontation. Neither the precise targeting implementation nor a mandatory lock-on model is approved.

**[Approved — recorded 2026-12-03]** *Seamless Free Combat & Optional Opponent Focus:* free-directional combat is the foundation; deliberate optional opponent focus supports committed confrontations without restricting movement freedom, directional evasion or responses to other threats. *Status note (2026-12-03):* this advances the preferred direction above to a high-level Approved Direction. No targeting implementation, lock-on model, selection algorithm or targeting UI is approved; acquisition, switching, release, input gestures, manual override, facing transitions, occlusion and UI remain open.

### 5.1 Candidate interaction model

| Behavior | Purpose | Status |
|---|---|---|
| Free-directional movement and attacks | Fight while exploring or handling several threats | Preferred foundation |
| Explicit manual aim | Attack intentionally, including in a direction different from movement | Recommendation |
| Subtle aim assistance | Correct small alignment errors when consistent with intent | Experimental |
| Context-sensitive basic melee orientation | Reduce manual aiming burden when intention is reasonably clear | Leading candidate |
| Optional opponent focus | Support deliberate confrontation and default orientation toward a chosen opponent | Preferred; implementation open |

*Status note (2026-12-03):* the table's statuses are retained as written on 2026-12-02. Free-directional movement and attacks, and optional opponent focus, are now approved at the high level (*Seamless Free Combat & Optional Opponent Focus*); explicit deliberate aim taking precedence and assistance that does not override intent are approved at the high level (*Player Intention & Spatially Honest Attacks*; *Intuitive Combat with Optional Precision*). Specific assistance and orientation behaviors remain Experimental / leading candidates.

**[Recommendation]** These should be complementary behaviors within one interaction model, not three mandatory modes. Focus should not become necessary to make ordinary combat work. It should preserve movement freedom and should not secretly provide damage or reach bonuses that make free combat inferior.

Separate movement direction, intended attack direction, optional target focus and displayed sprite facing conceptually. They can inform one another without being identical. Compare continuous world-space attack direction against discrete displayed facings; art convenience must not dictate hit precision. This separation is design guidance, not an approved Godot component architecture.

### 5.2 Target acquisition, switching and release

**[Experimental]** When focus is requested, prefer plausible opponents consistent with the player's intention rather than simply the nearest body. Retain focus while valid; avoid rapid automatic switching. Evaluate deliberate release, invalidation on defeat/removal, and range/visibility limits. P007's acquisition and release ranges are historical tuning only. Test switching only as necessary for a multi-opponent encounter; exact controls and priority are open.

**[Open]** Toggle versus hold, focused manual override behavior, whether override temporarily changes facing or changes the focused opponent, switching inputs, facing smoothing/hysteresis, line of sight, target marker visibility and collision/occlusion interactions. No final selection algorithm or targeting UI is chosen.

### 5.3 Leading focus candidates (2026-12-03)

**[Leading candidate — not approved]** Behaviors to evaluate, refining §5.2:

- **Stable retention:** keep a valid focus when another enemy approaches; do not switch automatically to a nearer threat.
- **Deliberate switching:** the player changes the focused opponent only through an explicit switch input.
- **Temporary manual override:** explicit aim can direct an attack elsewhere without changing the selected opponent.
- **Release on invalidation:** when the focused opponent becomes invalid (e.g., defeated or removed), release focus rather than automatically acquiring another. Exact invalidation conditions, including how a retreating creature is treated, remain open.
- **No hidden advantages:** focus grants no reach or damage bonus and does not force movement toward the opponent.

These refine the open questions above; they do not settle toggle/hold, gestures, ranges, line of sight or UI. P007's 7 m acquire / 9 m release ranges remain historical Prototype Assumptions.

## 6. Context-sensitive melee aiming and manual overrides

Quon preferred a combination of manual directional aiming with subtle assistance (B) and context-sensitive basic melee aiming (C), then favored natural melee orientation toward a plausible nearby enemy when no manual aim is supplied (A in the follow-up question). These were preferences/candidates, not approval of a specific targeting algorithm.

**[Approved — recorded 2026-12-03]** *Player Intention & Spatially Honest Attacks:* deliberate player intention takes precedence over automatic targeting, and assistance should improve control rather than override intent. *Intuitive Combat with Optional Precision:* ordinary combat remains approachable without continuous manual aiming, while deliberate directional aiming provides immediate additional control when desired. *Status note (2026-12-03):* these settle the principles behind the precedence below; the precedence order itself, candidate scoring, correction limits, aim activation, mouse aim semantics, stick deadzones and fallback remain unapproved.

**[Recommendation]** Proposed precedence for basic melee:

1. Deliberate directional aim has highest priority; any correction is conservative and consistent with that intention.
2. A deliberately selected valid opponent provides default orientation when no manual override is active.
3. Without explicit aim or focus, context-sensitive orientation may assist toward a plausible nearby threat.
4. Without a suitable target, use a predictable directional fallback.

**[Experimental]** Consider movement direction, current facing, proximity and recent aim to infer plausibility. Do not automatically spin to a slightly closer enemy behind a player who clearly intends to attack ahead. Assistance should not redirect a deliberately empty-space swing, force attack movement toward an opponent or extend the weapon's actual reach. Compare B (directional correction only) against B+C (add no-input contextual orientation) if necessary; no separate mode system is required.

**[Open]** Cone/range limits, candidate scoring, fallback (movement, last deliberate aim or facing), mouse intent when cursor is stationary versus active right-stick intent, handling of a focused target when manually aiming elsewhere, targets behind obstacles, and interactions with retreating creatures or non-hostile actors. Aiming and dodging must be checked independently.

### 6.1 Leading aim candidates (2026-12-03)

**[Leading candidate — not approved]** The precedence above remains the leading candidate, refined as: explicit directional aim, then a valid selected focus when explicit aim is not overriding it, then conservative contextual orientation toward a plausible nearby threat, then a predictable fallback. Deliberate empty-space swings must remain possible. A temporary explicit-aim override does not change the selected opponent (§5.3).

**[Leading candidate — not approved]** Treat travel direction, aim direction, opponent focus and visible sprite facing as separate concepts. Continuous ground-plane attack geometry is the leading candidate, distinct from the number of discrete sprite facings used for presentation. This is design guidance, not an approved component architecture.

### 6.2 Keyboard/mouse and controller ergonomics

**[Approved — recorded 2026-12-03]** *Input Method Parity & Ergonomics:* keyboard/mouse and controller support equivalent gameplay capabilities through appropriate, comfortable inputs; simultaneous movement, aiming, attacking and evasion inform control design. Bindings, remapping, focus gestures, held inputs, physical-device testing and comfort remain open.

**Earlier illustrative mapping (2026-12-02) — candidate only, retained as history**

| Action | Keyboard/mouse candidate | Controller candidate |
|---|---|---|
| Move | WASD | Left stick |
| Deliberate aim | Ground-projected cursor | Right stick |
| Basic attack | Mouse button | Shoulder or face button |
| Dodge | Space or another convenient key | Convenient shoulder or face button |
| Focus / release / switch | Dedicated key or directional input | Dedicated button or deliberate stick action |

These are illustrative interaction assignments, not final bindings. Ensure simultaneous movement, attack and dodge are comfortable, especially when manually aiming with a stick. Do not require constant twin-stick aiming for ordinary melee if natural orientation can provide dependable control. Test both devices; avoid assuming controller parity from keyboard results.

**Leading candidate mapping (2026-12-03) — provisional, not approved**

| Action | Keyboard/mouse candidate | Controller candidate |
|---|---|---|
| Move | WASD | Left stick |
| Optional explicit aim | Hold RMB to aim (compare with ordinary cursor-directed aim) | Right stick |
| Attack | LMB | RB |
| Evade | Space | LB |
| Focus / release | Q | LT |
| Switch focus | Mouse wheel while focused | Hold LT + deliberate right-stick flick |
| Interact (chest, NPC) | E | A |

**[Experimental]** Compare an RMB-hold explicit-aim modifier with ordinary cursor-directed aiming; avoid hidden idle-timer transitions between aim modes. Test tap/hold conflicts (e.g., LT focus versus LT-held switching) and actual gamepad ergonomics on physical devices. Keep spare inputs for later, justified abilities. All bindings, remapping and held-input behavior remain open.

## 7. Attack lifecycle and directional commitment

**[Approved — recorded 2026-12-02]** Responsive attack startup with limited directional correction, followed by brief directional commitment during the active strike. Preserve meaningful, readable recovery; exact cancellation and buffering are unresolved.

| Phase | Directional behavior | Intended experience |
|---|---|---|
| Startup | Responsive initiation; limited opportunity for aim to settle | Command is acknowledged promptly; intention is expressed |
| Active strike | Briefly commit the attack direction rather than continuously chase a moving opponent | Weight, clarity, timing and honest spatial consequences |
| Recovery | Readable transition back to normal control | Predictable opportunity to act again and learn commitment |

**[Experimental]** Compare P007's start-of-attack direction snapshot with limited early correction before the active strike. Preserve other attack parameters when practical. An initial small input buffer (previously discussed around 0.08–0.12 s) may help intentional near-boundary commands; it must not become a long queued attack chain. No buffer duration, held-attack behavior, cancellation window, hit-stop duration or combo structure is approved.

**[Recommendation]** A weapon's actual ground-plane geometry and the presentation of its swing should agree. Evaluate the enemy's meaningful hittable footprint rather than relying on sprite overlap or an arbitrary center point alone. A broad melee arc may hit more than one target if the geometry genuinely reaches them; focus does not automatically restrict a sweeping attack to one opponent. Exact hit policy, target counts and damage processing remain open.

### 7.1 Spatially honest attack geometry

**[Approved — recorded 2026-12-03]** *Player Intention & Spatially Honest Attacks:* attacks can affect multiple opponents when the actual attack geometry permits, independently of opponent focus. *Status note (2026-12-03):* this settles the high-level multiple-target principle recommended above; it does not approve a hit-processing method. Attack geometry, target eligibility, per-swing hit counts, obstruction and damage processing remain open.

**[Recommendation]** Consider explicit test cases with known expected results: aligned opponents that the swing should genuinely reach, near-miss geometry that should whiff, and the visible cue agreeing with both.

### 7.2 Commitment candidates and action priority

**[Approved — recorded 2026-12-03]** *Predictable Action Priority:* resolve overlapping inputs according to player intention, defensive responsiveness and meaningful action commitment. Cancellation and buffering should support deliberate actions without unwanted queued sequences. Exact priorities, phase boundaries, buffer length and expiry, held inputs, cancellation, attack follow-up and interaction conflicts remain open.

**[Leading candidate — not approved]** Attack commitment:

- Limited early aim correction during startup, then a weighted, committed active strike (consistent with the 2026-12-02 directions).
- Dodge cancellation available during startup, before commitment; the active strike is committed; an early-recovery restriction only if needed; recovery cancellation later in recovery.
- A short, expiring input buffer; no long action queue. The earlier illustrative 0.08–0.12 s buffer range (§7) and 60–80% active-strike movement range (§8) remain uncalibrated.
- One attack per press initially. Hold-to-repeat is a comfort/accessibility candidate and must not provide a tactical advantage.

**[Leading candidate — not approved]** Action-conflict resolution:

| Situation | Candidate resolution |
|---|---|
| Attack and evade requested together while idle | Favor the deliberate evade |
| Evade during attack startup | Cancel into evade when the startup cancel is available |
| Evade during the active strike | The committed strike completes its window |
| Defensive request just before availability | Short near-boundary defensive buffer, if evidence shows it is needed |
| Attack after a dodge | Attack follow-up once dodge recovery allows it |
| Attack versus deliberate interaction (chest, NPC) | Keep attack and interaction distinct inputs and outcomes |

None of these exact priority rules is approved. Specify known inputs and expected results for phase boundaries, simultaneous requests and focus invalidation before any approved test.

## 8. Movement during attacks

**[Approved — recorded 2026-12-02]** Pursue fluid movement with a brief weighted strike. Ordinary melee attacks preserve substantial player-driven mobility; the active strike introduces limited movement commitment and recovery restores mobility smoothly. The general experience is approved, not its speed multipliers or movement code.

Compared alternatives: mostly uninterrupted movement; mobile startup with a brief weighted strike (selected direction); strongly planted ordinary strikes. Heavy or particular weapon attacks may eventually use different levels of commitment; this is compatible with approved weapon diversity, not an approved weapon roster or unique attack rule.

**[Recommendation]** Distinguish speed from responsiveness. A brief reduction in travel speed should not feel like a dropped direction input. Keep startup responsive, limit displacement during the committed strike as needed, and restore full movement without a jarring transition. The earlier suggested 60–80% active-strike movement-speed range is an illustrative test candidate, not a calibrated or approved value. Compare against a full-mobility baseline and account for actual displacement, acceleration and animation.

**[Experimental]** Player-driven movement as the ordinary default is the leading recommendation; authored forward momentum/lunges may be explored for particular moves. Avoid automatic movement toward enemies merely because aim assistance selected them. Test whether weighted motion creates unwanted displacement near obstacles or treasure. No root-motion method, movement scaling curve or attack propulsion is approved.

**[Open]** Movement input during startup/active/recovery; aim correction while moving; speed and acceleration; interaction with collision; attack-specific momentum; dodge availability while attacking; weapon-specific commitment. Direction commitment and movement commitment are distinct controls, not necessarily the same timing window.

## 9. Defensive philosophy and dodge candidates

**[Approved — recorded 2026-12-02]** Responsive Tactical Evasion: evasion should be dependable, player-directed and skillful, supporting both positioning and timing rather than serving as an unlimited universal escape. Player-directed evasion takes priority over attack orientation as a high-level goal. The latest conversational agreement is interpreted narrowly as approval of this philosophy; no particular dodge rule is approved.

**[Approved — recorded 2026-12-03]** *Balanced Hybrid Tactical Evasion* (discussed 2026-12-02): pursue meaningful physical displacement with a brief damage-protection interval. Both leaving a threat's hit area and correctly timed protection during overlap are legitimate defensive strategies. Successful evasion should support tactical repositioning and offensive follow-up. Begin mechanical exploration with a simple dodge-centered foundation rather than requiring additional defensive resources. This does not validate P007's dodge implementation or approve any timing, distance, collision, steering, cooldown or animation.

### 9.1 Leading models

| Model | Tactical emphasis | Status |
|---|---|---|
| Physical evasion | Move beyond the actual hit area | Experimental alternative |
| Timing-based invulnerability | Overlap the strike with a protected interval | Experimental alternative |
| Hybrid evasion | Reposition and use a brief protection interval | Leading candidate; window not approved |

*Status note (2026-12-03):* the table records the 2026-12-02 comparison. Hybrid evasion is now the approved high-level model (*Balanced Hybrid Tactical Evasion*); its protection window and movement remain unapproved. The physical-only comparison below remains a useful diagnostic if protection obscures positioning, not a competing direction.

**[Recommendation]** Compare the hybrid with physical evasion if the protection window obscures positioning or makes dodge-spamming optimal. P007's dodge remains a useful starting reference, not the final design. The protection, movement and recovery intervals should communicate actual gameplay; do not assume the entire visible animation is invulnerable.

### 9.2 Candidate direction rules

- **[Experimental]** When movement input is supplied, evade in that direction regardless of attack facing or focus.
- **[Experimental]** When no movement input is supplied and an opponent is focused, backstep away from that opponent. This addresses the candidate problem of neutral focus dodges traveling into the opponent in P007.
- **[Experimental]** Without focus or movement input, compare last movement direction with another predictable fallback (e.g., backward relative to deliberate facing). Avoid hidden selection of a new target or escape direction.

### 9.3 Dodge cancellation and availability

**[Experimental]** Explore cancellation in startup, brief non-cancellable active strike, and recovery cancellation before the entire recovery finishes. Contrast with P007's late-recovery cancel while retaining comparable encounter and presentation. Consider a short buffer for intentional defensive requests near availability, if needed. No phase window or priority rule is approved.

**[Open]** Dodge versus roll/backstep animation; distance, speed, duration, steering, cooldown or recovery; invulnerability start/end; contact at phase boundaries; collision with opponents and scenery; repeated dodges; neutral behavior; cancel and buffer rules; controller ergonomics; whether holding dodge repeats it. No stamina system or perfect-dodge bonus is required to begin the investigation.

**Next discussion:** Finish defining candidate dodge direction, protection and recovery behavior before evaluating stagger and enemy reactions. Design the smallest experiment only when its question and scope are ready for approval.

*Status note (2026-12-03):* that discussion has taken place; its leading candidates are in §9.4. The smallest experiment has not been designed or approved.

### 9.4 Leading evasion candidates (2026-12-03)

**[Leading candidate — not approved]** Refines §§9.2–9.3:

- Movement input determines dodge direction, independently of attack facing or focus.
- Neutral input with an opponent focused: backstep away from that opponent.
- Neutral input without focus: compare the last meaningful movement direction with a backstep; avoid hidden target or escape selection.
- Brief displacement and protection, quick restoration of mobility, predictable availability.
- Protection does not imply passing through enemy or scenery collision.
- Retain P007 dodge values for controlled comparisons where compatible.

No final dodge distance, protection window, steering, cooldown or animation is chosen. Special threat exceptions (attacks that protection should not cover) remain open.

### 9.5 Recommended initial exclusions

**[Recommendation — scope only]** Begin without stamina, blocking, parrying, perfect-dodge rewards, combo trees, defensive relics, supernatural combat powers or an expanded weapon roster. These are initial scope recommendations, not formal Deferred or Rejected decisions; reconsider any of them when play reveals an important missing tactical layer.

## 10. Stagger, interruption and enemy reactions

**[Approved — recorded 2026-12-02]** Skillful offensive pressure and appropriate interruption opportunities belong in the combat philosophy. This is not approval of a stagger mechanic, poise meter, universal interruption rule or specific enemy AI.

**[Recommendation]** Distinguish three possible responses to a successful hit: readable feedback without interruption; a brief recoil/reposition; and a meaningful interruption of an ongoing action. Not every damage event needs to interrupt the opponent. A hit should feel consequential without making every enemy helpless. Avoid stun-locks and equally avoid arbitrary uncommunicated immunity.

**[Experimental]** Potential candidate tests: ordinary hit response; interruptible threat preparation; committed enemy attack that resists an ordinary strike; exposed recovery following a missed attack. These are separate questions and can be represented by a few simple behavior variations, not a generalized poise/status framework. King hurt reactions and interruption/cancellation of his own actions also need investigation. Exact thresholds, reaction lengths, immunity and knockback rules remain open.

**[Leading candidate — not approved] (2026-12-03)** Distinguish feedback-only, physical recoil and interruption responses. Enemy threat preparation may be interruptible early; a committed enemy attack resists ordinary interruption; a missed or completed attack leaves a recovery opening. Avoid stun-lock and arbitrary uncommunicated immunity. No poise system, universal stagger rule or automatic currency drop is implied. King hurt reactions remain open.

### 10.1 GoldKing-specific creature interaction

**[Approved — recorded]** Glimmers (working name) are woodland creatures associated with gathering seeds, scavenging, reflective objects, territory and protection. Protective aggression with readable warnings is the leading first-combat treatment; retreat on defeat is preferred. Their anatomy, detailed ecology, attacks, AI and wealth-sensitive behavior remain unresolved (Decision Log, November 27; Early Adventures v0.2).

**[Experimental illustration]** A Glimmer guards cargo, signals discomfort with the King's approach, lunges, and briefly recovers. The King might reposition, dodge and punish, apply correctly timed pressure, or disengage. A second creature might create a different positioning question. Exact lunge, recoil and retreat behaviors are not approved. A defeated creature need not drop currency; treasure may be what it guards or where it leads the player.

**[Recommendation]** Establish readability of threat, direction, timing and recovery before expanding enemy variety. In multi-opponent tests, manage simultaneous attack pressure and screen visibility without making every fight an identical queue of turns. Enemy group coordination, spacing, attack scheduling and target-switching details remain open. The final creature roster and bosses are separate investigations.

### 10.2 Multiple-enemy combat pressure

**[Approved — recorded 2026-12-03]** *Readable Multi-Enemy Combat Pressure:* group encounters reward awareness, positioning, timing and intelligent offense and defense. Preserve active, believable enemy behavior while avoiding excessive or unreadable simultaneous pressure. *Status note (2026-12-03):* this settles the high-level aim of the recommendation above; spacing, timing, coordination, threat overlap, disengagement, offscreen warnings and difficulty remain open.

**[Leading candidate — not approved]** Begin with simple local enemy behavior, spacing and attack timings. Introduce a group coordinator only if evidence shows local behavior cannot keep pressure readable. No coordinator, attack-token framework or exact creature behavior is approved. Glimmer guarding, approaching, scavenging and retreat are illustrative variations of the existing approved creature direction (§10.1), not an encounter specification.

Group-pressure interactions with the King's controls depend on §5.3 (focus retention and switching), §6.1 (aim precedence), §7.1 (multiple-target geometry) and §9.4 (evasion direction).

## 11. Minimum Evaluable Presentation (MEP)

**[Recommendation]** MEP is the smallest amount of art, animation, audio and feedback needed to fairly evaluate a gameplay question. It is a proposed development concept, not an approved asset specification, pipeline, visual style or milestone. P007's presentation was a confound, so improve legibility sufficiently to distinguish control, mechanical and presentation problems. Do not wait for finished original artwork.

### Combat presentation needs to evaluate

| Interaction | Minimum useful candidate cue |
|---|---|
| Locomotion and orientation | Recognizable travel direction, facing and transitions |
| Independent aim / focus | Readable attack direction while moving elsewhere; clear focus indication if tested |
| Startup / active / recovery | Distinct preparation, contact and settle poses; timing aligned to actual combat phases |
| Weighted strike | Visible physical intent, without misleading displacement or foot sliding |
| Confirmed hit versus miss | Distinct contact response, restrained impact audio/VFX, readable enemy reaction |
| Dodge | Distinct evasive pose/motion and understandable protection/recovery behavior |
| Enemy intent | Neutral behavior distinguishable from warning, strike and recovery |
| Retreat | Clearly distinguishable from hostile attack or death |
| Hit geometry | Debug truth overlay for development; ordinary effects communicate the actual direction/area |

**[Recommendation]** Start with one licensed directional humanoid proxy, one creature proxy, native effects and a few appropriate licensed sounds. Evaluate the asset report's E1 candidate before choosing a pack. Directional locomotion (including strafing/backward behavior), attack, dodge, hurt and enemy warning/recovery coverage matter more than visual resemblance to the final King. Compare RGS_Dev and SmallScaleInt as research leads, not purchases or selections; a Quaternius or other licensed creature proxy plus a simple authored warning pose may be sufficient. One coherent modular woodland/ruin kit can support later exploration tests. A pixel-art proxy is not a final pixel-art style decision.

**[Recommendation]** Keep visual playback replaceable and aligned with authoritative gameplay timings, hit areas and collision. Validate pivots, ground contact, scale, camera-relative views and actual frame coverage in engine. Do not adopt an animation architecture merely because a stock pack uses it. Record missing poses and how they limit interpretation. No specific Godot visual node, exporter, shader, animation roster or art tool is mandated.

**[Open]** Candidate pack contents, licenses, creator provenance and collaborator rights must be checked before acquiring/integrating. The November 28 asset report is not an installation, rights audit or compatibility test. Final art style, character design and production workflow remain open. The report's same-character comparison (E2: reduced-frame hand-drawn, cutout and 3D-assisted rendering) can proceed later when provisional original form studies support it; it is not a prerequisite for combat experimentation. AI-assisted commercial art policy remains unapproved.

### Character and treasure coherence

The King is canonically good-hearted, charismatic, flawed, proud and genuinely gold-loving. The current exploratory art brief favors a compact, naturally powerful, burly physique and an expressive, theatrical personality; final appearance is not approved. His initial adventuring inexperience should be portrayed through acting rather than deliberately unreliable controls. Humor can coexist with convincing action and genuine danger. Treasure reactions should be expressive but not conceal threats or force repetitive delays.

## 12. Candidate experiments and First Integrated Playable evaluation

All proposed tests below are **Recommendations / Experimental Ideas, not authorized prototypes, specifications or milestones**. Use one reusable scene where practical; isolate a question only when changing several variables would obscure the answer. No new prototype number is assigned.

*Status note (2026-12-03):* §§12.1–12.3 are retained as the 2026-12-02 learning menu. The current recommended combat-first sequence and the decision checkpoint are in §§12.4–12.5.

### 12.1 Bounded combat investigation

**Primary learning question:** Can players intentionally attack, evade and reposition in a way that rewards spacing, timing and understanding the opponent, rather than indiscriminate repeated attack inputs?

| Candidate comparison | Variable | What to hold constant where practical |
|---|---|---|
| Evaluable presentation check | Existing placeholders vs clearer poses, direction, warning/contact cues; audio separately if useful | Existing mechanics, P007 encounter/camera and input condition |
| Free aiming | Deliberate directional aim vs conservative assistance; add context-sensitive orientation as a separate comparison if needed | Weapon geometry/timings, enemy and arena |
| Optional focus | Free combat vs available deliberate focus; voluntary use, release and switching | Same free baseline and encounter |
| Attack movement / commitment | Full or high mobility vs brief weighted active strike; direction correction tested independently as needed | Weapon, enemy, input and feedback |
| Evasion and reactions | Direction/fallback, physical vs hybrid evasion, recovery/cancel or interruption rules (one meaningful variable at a time) | Readable enemy behavior, attack geometry and starting state |
| Contextual encounter | One opponent, two opponents, then compact woodland/waystation-like context | Core controls and representative weapon |

This is a learning menu, not a mandated sequence of six tests. The asset report's E1 can provide the presentation comparison without being a separate gameplay prototype. Keep the single-opponent comparison interpretable before evaluating multiple threats. Reuse P007 tuning for controlled comparisons where compatible; if changing it is necessary, document the reason and distinguish the resulting condition.

### 12.2 Draft success/failure signals

| Question | Useful observation / measurement | Warning signal |
|---|---|---|
| Does intent translate to action? | Intended vs actual attack direction, unexpected target switches, successful retreat-attacks | Persistent unintended turns, missed direction, focus required to fight reliably |
| Does commitment feel responsive? | Player recognizes attack phase and can predict when movement/defense returns | Dropped-input sensation, excessive slide, arbitrary cancellation |
| Is defense trustworthy? | Player explains evade direction and danger timing; intentional versus accidental failures | Neutral dodge surprises, unclear protection, repeated evade solves every threat |
| Is fighting skillful? | With unchanged equipment, repeated attempts show better spacing, timing, hit efficiency or damage avoidance; explain why | Indiscriminate repeated attack consistently matches informed play across meaningful measures |
| Does offense matter? | Players take deliberate openings and sometimes sustain appropriate pressure | Permanent stun-lock or only one tedious safe response |
| Is presentation truthful? | Players distinguish warning, active strike, recovery, hit/miss, retreat; actual hit geometry agrees with cues | Sprite/arc mismatch, hidden warning, effects obscure action |
| Is combat enjoyable? | Player reports and voluntary desire to repeat or take optional fights, apart from rewards | Fighting only for loot, avoidance caused by confusing controls |

**[Recommendation]** Record attack attempts and unintended outcomes, damage taken, dodge timing errors, repeated attack performance, completion time where meaningful, and player explanations. Compare novice and learned attempts at the same gear, enemy and wealth state. Use developer tests for diagnosis and a few fresh testers where feasible. Counterbalance A/B order and keep device conditions explicit. Before any approved test, define concrete tolerances and sample expectations; a tentative 4/5 responsiveness/readability/enjoyment goal may be useful but is not a validated threshold. No new quantitative findings exist yet. Passing regressions is necessary for reliability, not proof of enjoyment. Do not collapse all evidence into one fun score or treat optional fight avoidance as inherently bad.

### 12.3 Combat in the wider adventure

**[Approved — recorded]** Layered acquisition replaces a predominantly scattered-gold experience; meaningful wealth comes from discoveries and accomplishments. Contextual creature wealth, optional hidden discoveries, treasure-driven pacing and the expedition/homecoming relationship remain central. Not every creature drops gold. Ordinary gold does not automatically slow traversal. Wealth-driven external danger, failure loss, gold powers and treasure persistence must retain their distinct statuses.

**[Recommendation]** In a future integrated test, fighting near desirable treasure should create understandable choices: engage, reposition, avoid, explore another route where appropriate, or take a considered risk. Combat skill and growing wealth should complement one another. Do not invisibly scale every enemy to erase the player's power gain. A guarded cache, creature carrying a reflective object or cargo recovery can express folklore and value without requiring a generic drop table. These examples are not approved encounters.

**[Recommendation]** Continue outlining the condensed *A Very Profitable Rescue* candidate: humble camp, compact connected woodland road, optional detour, merchant/cargo interaction, readable encounter, desirable discovery, return with visible progress and one meaningful purchase/next goal. The approved eleven-step Adventure 01 blueprint is not a mandatory FIP deliverable. Layered authored discovery (Treasure Design experiment A) and clue/independent discovery (C) can be evaluated together. Chest/reward delivery (B) can be a bounded comparison; physical spill plus proximity remains a preferred candidate. Temptation and safe return (E) can fit the integrated loop using explicitly provisional risk rules. Optional folklore recognition (D) can wait if it expands scope. Do not reopen the settled acquisition philosophy.

Evaluate the three pleasures separately: **Playing** (control, action, exploration, acquisition); **Progressing** (wealth, camp and useful equipment); **Playing GoldKing** (character, folklore, temptation and distinctive encounters). Observe why players continue or return, what they remember and whether they want another expedition. A player successfully pursuing every treasure is not automatically evidence of failed temptation.

**[Recommendation to keep outside initial FIP candidate]** Supernatural Midas-inspired powers, boss hoards, full exile cinematic, many weapons, complex relic synergies, stamina/parry/combos without a demonstrated need, production economy, mining, deep legendary mysteries, universal persistence and finalized asset pipeline. These are scope recommendations, not permanent exclusions from GoldKing. Do not conflate supernatural gold powers with approved ordinary wealth-driven power/external danger.

### 12.4 Recommended combat-first evaluation checkpoints (2026-12-03)

**[Strong Recommendation — not approved phases]** **Primary question:** Can the player intentionally move, attack, evade and respond to multiple threats in enjoyable, readable combat that rewards timing and positioning? Assess control accuracy, readability, intrinsic enjoyment and learned mastery separately. P007 remains **Iterate**; its single-developer preference for opponent focus is promising, not evidence of group combat, final balance or device parity.

| Candidate checkpoint | Learning question | Scope boundary |
|---|---|---|
| A — Minimum Evaluable Presentation / E1 | Do clearer cues reduce P007's ambiguity? | Compare clearer presentation against the existing P007 placeholders while holding mechanics, geometry, timings, opponent and camera constant where practical. Any new gameplay belongs to B or C. |
| B — Single-opponent combat interaction | Can players deliberately move, aim, retreat-attack, focus, dodge and follow up? | One basic weapon, one readable opponent, the same arena. Compare individual uncertain rules only where needed. |
| C — Multiple-enemy combat | Can players react to another threat, switch focus, use spatially honest sweeps and escape pressure? | Reuse the opponent and environment; start with two opponents. Add a third only when two cannot answer a meaningful unresolved question. |
| D — Integrated adventure experience | Do combat, exploration, treasure, temptation and homecoming form an enjoyable GoldKing experience? | Candidate compact road/camp/merchant slice; requires separate FIP scope approval. No mandatory full Adventure 01 and no new systems. |

This sequence is a Strong Recommendation for planning, not an approved production milestone or a new prototype sequence. **No prototype identifier (including P008) is assigned.** Prefer one reusable test scene with controlled checkpoints rather than four separately numbered prototypes. Preserve the baseline build and regression coverage. Compare both input devices; use developer tests plus a few fresh testers when feasible, and counterbalance meaningful comparisons. Before authorizing any test, specify initial tuning, acceptance criteria, a timebox and stop conditions.

**Candidate evidence:** intended versus actual attack direction; unintended focus changes; neutral and directional evade errors; hit/whiff comprehension; readable warning, contact and recovery; avoidable damage taken; repeated-attack/dodge performance compared with informed play at fixed gear; input comfort; voluntary replay or optional engagement. Record behavior and ratings separately. Consider explicit test cases for aligned multi-hit and near-miss geometry (§7.1), and known inputs with expected results for phase boundaries, simultaneous requests and focus invalidation (§7.2). Do not count rapid repeated input as mastery, and do not assume all fight avoidance is bad. Passing technical checks is necessary but is not evidence of fun. **No new measurements have been made.**

### 12.5 Decision checkpoint after MEP findings

The MEP / E1 investigation was handed off to the parallel Asset Development & Art Pipeline conversation (§13.3). Its findings have **not yet** been brought back into the Creative Director conversation or this reference.

**[Strong Recommendation]** When they return, review the asset findings and this combat design together before approving any playable development scope. Assess temporary asset coverage, licensing/provenance and collaborator access, integration effort and limitations. If presentation and control uncertainty would still prevent fair integration, recommend a bounded combat-first evaluation; if they are already manageable, incorporate checkpoints A–C into a separately approved FIP milestone. E1 remains proposed: no acquisition or installation is approved. E2 (original-character animation comparison) is separate and not a prerequisite.

*Status update (2026-12-03):* The parallel investigation's results were reviewed and Quon approved **Presentation-First Combat Evaluation** (Decision Log, 2026-12-03). This supersedes the "no acquisition" line above only for **E1-A1**: asset suitability, permitted free ($0) asset acquisition, inspection, and bounded technical compatibility testing against the unchanged P007 baseline. Full E1 integration, checkpoints B–D, candidate mechanics, and FIP scope still require separate approval. No prototype identifier is assigned.

*Status update (2026-12-04):* Checkpoint A (§12.4) is complete, without the controlled comparison originally envisaged:
- E1-A2 (a separate scene with read-only stock-art adapters over unchanged P007 gameplay) was implemented and accepted as the Minimum Evaluable Presentation and working baseline. The placeholders are retained as fallback and reference.
- The E1-A3 controlled comparison was omitted (Decision Log, 2026-12-04, *Minimum Evaluable Presentation Acceptance & Working Baseline*).
- **Evidence:** qualitative only: Quon's visual inspection, five Good and four Acceptable (record: `GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md` §§30–31). Presentation benefits are not quantitatively validated, and P007's mechanics are not validated by E1.
- **Inspection-raised candidates** for checkpoint B planning, none approved: a backstep in place of rolling, relaxed exploration locomotion, clearer attack preparation, movement responsiveness.
- **Next planning priority:** **Checkpoint B — Core Combat Refinement**. Its scope is not approved.

## 13. Decision register, open questions and handoff

### 13.1 Approved Directions (recorded 2026-12-02 and 2026-12-03)

**Seven Approved Directions (recorded 2026-12-03)**

Recorded in `GOLDKING_DECISION_LOG.md` as seven entries dated 2026-12-03, consolidated from Quon's agreements in the Creative Director conversation (the hybrid evasion discussion took place 2026-12-02). The Decision Log holds the full records and wins if wording differs. High-level design intentions only; no separate approval by Jason is inferred and no mechanic, value or evidence status is created.

| Direction | Summary | Detail here |
|---|---|---|
| Balanced Hybrid Tactical Evasion | Physical displacement plus a brief protection interval; leaving the hit area and timed protection are both legitimate; supports repositioning and follow-up; simple dodge-centered start | §9 |
| Seamless Free Combat & Optional Opponent Focus | Free-directional foundation; optional focus without restricting movement, evasion or response to other threats | §5 |
| Player Intention & Spatially Honest Attacks | Deliberate intent over automatic targeting; assistance never overrides intent; multiple hits when geometry permits, independently of focus | §§6–7.1 |
| Readable Multi-Enemy Combat Pressure | Group encounters reward awareness, positioning, timing, offense and defense; active enemies without unreadable simultaneous pressure | §10.2 |
| Intuitive Combat with Optional Precision | Approachable without continuous manual aim; deliberate aim gives immediate extra control | §6 |
| Input Method Parity & Ergonomics | Equivalent capabilities on keyboard/mouse and controller through comfortable inputs | §6.2 |
| Predictable Action Priority | Overlapping inputs resolved by intention, defensive responsiveness and commitment; no unwanted queued sequences | §7.2 |

**Five Approved Directions (recorded 2026-12-02)**

The following records are compact Decision Log wording, consolidated December 2 from the user's agreements in the Creative Director conversation. They capture high-level design intentions only. They are recorded in `GOLDKING_DECISION_LOG.md` as five entries dated 2026-12-02; if wording differs, the Decision Log wins. Individual approvals are not backdated and no separate approval by Jason is inferred. No new mechanic or evidence status is created.

#### Responsive Attack Startup & Directional Commitment

**Category:** Combat / Controls & Interaction Model  
**Decision:** Pursue responsive attack startup with limited directional correction, followed by brief directional commitment during the active strike. Preserve meaningful recovery without committing to specific cancellation or buffering rules.  
**Status:** Approved Direction — high-level; recorded in the Decision Log (2026-12-02).  
**Reasoning:** Supports fluid directional combat, tactical timing and truthful attacks without continuously chasing a moving target.  
**Existing Decisions Affected:** Extends Expressive Adventure Combat (November 27, Gameplay Foundation §9); preserves P007 evidence and provisional timings.  
**Questions Still Open:** Correction/commitment windows, recovery, hit geometry, buffering, cancellation and weapon differences.

#### Fluid Movement & Weighted Strikes

**Category:** Combat / Movement & Attack Commitment  
**Decision:** Preserve substantial player-driven movement during ordinary melee attacks, with responsive startup, limited movement commitment during the active strike, and smooth restoration of mobility in recovery.  
**Status:** Approved Direction — high-level; recorded in the Decision Log (2026-12-02).  
**Reasoning:** Balances mobility, physical impact and tactical positioning without making ordinary attacks feel rooted or unresponsive.  
**Existing Decisions Affected:** Builds on Expressive Adventure Combat and Responsive Attack Startup & Directional Commitment. Does not reintroduce automatic ordinary-gold movement penalties.  
**Questions Still Open:** Movement scaling, phase durations, acceleration, authored momentum, cancellation and weapon-specific behavior.

#### Skill-Based Combat Depth

**Category:** Combat / Skill & Mastery  
**Decision:** Reward spacing, timing, positioning, enemy knowledge and tactical decision-making. Keep combat approachable without making indiscriminate repeated attacks consistently optimal; players should improve through mastery rather than rely only on equipment strength.  
**Status:** Approved Direction — high-level; recorded in the Decision Log (2026-12-02).  
**Reasoning:** Supports sustained engagement and meaningful player learning without fighting-game complexity or constant high difficulty.  
**Existing Decisions Affected:** Extends Expressive Adventure Combat; preserves weapon diversity, wealth power and intrinsic combat enjoyment.  
**Questions Still Open:** Exact mechanical expressions, difficulty progression, balance, enemy variety and evaluation thresholds.

#### Balanced Offensive & Defensive Combat

**Category:** Combat / Offensive & Defensive Interaction  
**Decision:** Pursue both readable defensive reactions followed by opportunities to punish and skillful offensive pressure, including appropriate interruption opportunities. Use dodge-and-punish as the preferred starting interaction for investigation, not the only intended combat rhythm.  
**Status:** Approved Direction — high-level; recorded in the Decision Log (2026-12-02).  
**Reasoning:** Makes aggression and defensive timing meaningful while avoiding shallow attack spam and exclusively passive wait-and-counter combat.  
**Existing Decisions Affected:** Builds on Expressive Adventure Combat, Skill-Based Combat Depth and weighted-strike directions.  
**Questions Still Open:** Stagger and interruption rules, vulnerabilities, enemy responses, defensive windows, aggression balance and multi-enemy behavior.

#### Responsive Tactical Evasion

**Category:** Combat / Defensive Philosophy  
**Decision:** Pursue responsive, dependable, player-directed evasion that rewards positioning and timing, prioritizes evasion intent over attack orientation, and does not become an unlimited universal escape.  
**Status:** Approved Direction — high-level; recorded in the Decision Log (2026-12-02). The user's agreement with the December 2 recommendations is interpreted narrowly as approval of the defensive philosophy, not of any specific candidate rule.  
**Reasoning:** Complements weighted strikes and skillful offense while preserving trustworthy movement/defense and meaningful tactical decisions.  
**Existing Decisions Affected:** Extends Expressive Adventure Combat and Balanced Offensive & Defensive Combat; informed by P007 without promoting its dodge implementation.  
**Questions Still Open:** Exact directional and neutral-input behavior, physical vs hybrid evasion, invulnerability, cooldown/recovery, distance, collision, steering, cancellation, buffering and repeated-dodge balance.  
*Status note (2026-12-03):* physical vs hybrid evasion is settled at the high level by *Balanced Hybrid Tactical Evasion*; the other questions remain open.

### 13.2 Remaining status boundaries

**Status update (2026-12-22)** — Quon accepted the [Pass 02.2 duel](../features/checkpoint_b_pass02_enemy_interaction_integrated_duel.md) as the working single-opponent baseline. See §13.7. Earlier statuses are dated. This reference and *The Science and Art of Satisfying Combat* inform experiments only.

**Status update (2026-12-21)** — For Checkpoint B Pass 01, read earlier candidate statuses with §13.6 and the [Decision Log](../GOLDKING_DECISION_LOG.md). This working reference grants no implementation authority.

*Updated 2026-12-03.* Where a status changed, the 2026-12-02 status is kept in parentheses.

| Subject | Status |
|---|---|
| Free-directional combat with optional opponent focus | Approved high-level direction, 2026-12-03 (was: preferred direction). Targeting implementation, acquisition/switching/release and UI open |
| Focus retention, deliberate switching, temporary override, release on invalidation (§5.3) | Leading candidates; not approved |
| Natural context-sensitive basic melee orientation | Leading candidate |
| Explicit aim priority and conservative assist | Principle approved at high level, 2026-12-03 (was: Strong Recommendations); precedence order and algorithm remain leading candidates / open |
| Continuous attack geometry / multiple-target arc | Multiple-target capability where geometry permits approved at high level, 2026-12-03 (was: recommended investigation); hit processing and continuous-geometry implementation open |
| Hybrid evasion and brief protection window | Hybrid model approved at high level, 2026-12-03 (was: leading experimental candidate); protection window, distance and collision open |
| Directional and neutral focused/unfocused dodge rules (§9.4) | Experimental / leading candidates |
| Stagger, hit reactions, interruption (§10) | Open / leading candidates |
| Enemy group behavior and coordination (§10.2) | Readable group pressure approved at high level, 2026-12-03; simple local behavior first is a leading candidate; coordination open |
| Attack buffer, cancel windows, exact mobility and attack timing (§7.2) | Predictable action priority approved at high level, 2026-12-03; commitment, buffer and arbitration rules are leading candidates; values Open / Experimental; P007 values remain Prototype Assumptions |
| Optional precision and input-method parity (§6) | Approved at high level, 2026-12-03 |
| Keyboard/mouse and controller bindings (§6.2) | Provisional candidates; not approved |
| Stamina, blocking, parrying, perfect-dodge rewards, combo trees, defensive relics, supernatural combat powers, expanded weapon roster | Recommended initial exclusions (§9.5), not formal Deferred/Rejected |
| Weapon roster, relic interactions, gold-power mechanics, bosses | Open; future dedicated work |
| Minimum Evaluable Presentation, stock pack shortlist, E1/E2 | E1 accepted 2026-12-04 as MEP and working baseline (temporary assets; E1-A3 omitted; §12.5). Final pack selection, animation pipeline and E2 remain unapproved (was: E1-A1 authorized 2026-12-03; earlier: candidate experiments) |
| Combat-first evaluation checkpoints A–D (§12.4) | A complete via E1 (2026-12-04). B was then a planning priority. Quon accepted the 02.2 single-opponent baseline on 2026-12-22 (§13.7). C–D remain unapproved. No prototype ID. |
| Condensed Adventure 01 FIP | Candidate, no scope or implementation approval |

### 13.3 Consolidation and next steps

**Recommended documentation-only handoff:** Add this reference at the proposed `docs/working/` path; record the five approved directions in `GOLDKING_DECISION_LOG.md`; update Gameplay Foundation §9 and the Early Adventures v0.2 Combat Context cross-reference. Annotate older blanket statements that all aspects of commitment and defense are unapproved so the new high-level directions are clear, while preserving historical entries and all remaining mechanical uncertainties. Cross-reference the asset production research as supporting material using its actual repository path once verified. Do not duplicate the already-recorded November 28/December 1 treasure decisions. No Context or Prototype Log changes are needed to create new canon or findings. Preserve historical test results; avoid new prototype IDs, code, asset additions or scope authorization. Review and synchronize Project Sources after a separately approved repository merge.

**Status (2026-12-02):** The documentation consolidation above was carried out on 2026-12-02. The asset production research is registered as supporting research at `docs/research/GoldKing_Efficient_Game_Asset_Production_and_Animation_Pipeline_Research_v1.0.md` and cross-referenced in §1.

**Parallel Asset Development & Art Pipeline assignment (next handoff):** Focus on the E1 / MEP question: identify a small affordable temporary kit capable of honestly showing independent movement/facing, weighted strikes, evade, warning, contact, recoil/recovery and retreat. Return a ranked shortlist, action/direction coverage matrix, missing clips/workarounds, license/provenance/collaborator-access review, effort/cost assumptions and a proposed in-engine comparison. Prioritize readable combat; environment, treasure and equipment cues can be supporting candidates for later integration. No downloads, purchases, installation, new runtime dependency, permanent art pipeline or final original artwork requirement is authorized by this reference.

**Creative Director next investigation:** Continue dodge mechanics, then stagger/interruption and enemy reactions/openings. Resolve cancellation/buffering and multi-enemy controls only to the level required for a bounded playable experiment. Continue FIP planning in parallel. Bring asset findings and interaction proposals together at a scope approval checkpoint; decide whether a focused test is needed or can be part of integrated development. Do not assign a new standalone prototype simply to answer every uncertainty.

**Status (2026-12-03):** The Creative Director investigation of the Combat Controls & Interaction Model is complete for its current stage. Dodge, stagger/interruption, multi-enemy and action-priority discussions produced the seven directions recorded on 2026-12-03 (§13.1) and the leading candidates in §§5.3, 6.1–6.2, 7.1–7.2, 9.4–9.5 and 10–10.2. The MEP / E1 handoff above was posted to the parallel Asset Development & Art Pipeline conversation; its findings are not yet available here. **Next:** bring the asset findings and this combat design together at the decision checkpoint in §12.5 before approving any playable development scope. FIP planning remains approved; its implementation remains unauthorized.
**Status (2026-12-04):** The §12.5 decision checkpoint has been passed. The asset findings returned, E1 was accepted as the working presentation baseline, and E1-A3 was omitted (§12.5 status update). **Next:** plan Checkpoint B — Core Combat Refinement in the Creative Director conversation. Its scope, and any implementation, require separate approval. FIP implementation remains unauthorized.
**Status (2026-12-04, later):** Quon approved Checkpoint B — Core Combat Refinement as a milestone of six increments (B1–B6) and the B1 Movement & Directional Control planning direction (Decision Log, 2026-12-04). This adopts checkpoint B of §12.4 as an approved milestone; checkpoints C–D remain Strong Recommendations. B1 planning: `features/checkpoint_b1_movement_directional_control.md`. No increment's implementation and no candidate mechanic in this reference is approved.
**Status (2026-12-06):** B1 was implemented and accepted as the working baseline. Existing movement tuning stays the default, and the scene `game/prototypes/checkpoint_b/combat_refinement.tscn` is the context for further combat refinement (Decision Log, 2026-12-06). **Next planning priority:** B2 — Aiming & Opponent Focus. Its scope, candidate mechanics and implementation are not authorized. Playtest-raised candidates: §13.5.

**Status (2026-12-21):** Quon approved Pass 01 — Player Combat Control & Expression (B2–B4) and Pass 02 — Enemy Interaction & Integrated Duel (B5–B6) within Checkpoint B. Pass 01 creative planning is next on the accepted B1 baseline. The existing learning objectives, validation requirements and candidate statuses carry forward. Gameplay implementation remains unauthorized. See [Gameplay Foundation §9](../GOLDKING_GAMEPLAY_FOUNDATION.md#9-combat-identity).

**Later on 2026-12-21** — Quon approved B2–B4 direction and bounded local implementation with five amendments. See §13.6. Human gameplay acceptance remains pending.

**2026-12-22** — The bounded B5–B6 investigation culminated in acceptance of the integrated duel. See §13.7 for the scope of that decision.

### 13.4 Revision history and limitations

- 2026-12-22 — Recorded Pass 02.2 acceptance and retained the historical candidates.
- 2026-12-21 — Added Pass 01 status notes and §13.6 while preserving the earlier candidates.

- **v0.1 — 2026-12-02:** Consolidates current conversational combat approvals and preferences, P007 evidence, unresolved interaction candidates, asset/presentation requirements and recommended evaluation approach. No new gameplay results, repository edits, asset verification, canon or implementation approval. The five approvals are not yet recorded in the supplied authoritative Sources. Numerical candidate values are illustrative and no independent combat research or live asset/license check was performed for this consolidation.
- **v0.1 synchronization — 2026-12-02:** Repository integration. Recorded the five approvals in the Decision Log and Gameplay Foundation §9; replaced "pending consolidation" labels with "recorded 2026-12-02"; added consolidation status notes (§1, §13.1, §13.3). The asset research report was subsequently added at `docs/research/GoldKing_Efficient_Game_Asset_Production_and_Animation_Pipeline_Research_v1.0.md` and cross-referenced in §1 and §13.3. No substantive content, candidate, evidence or status change; version retained.
- **v0.1 revision — 2026-12-03:** Integrated the approved temporary consolidation brief `GOLDKING_COMBAT_INTERACTION_CONSOLIDATION_2026-12-03.md` (not retained in the repository). Recorded seven high-level directions in the Decision Log and Gameplay Foundation §9; added the [Approved — recorded 2026-12-03] key and dated status notes in §§1, 5–7, 9–10, 12–13 without removing earlier wording; added §§5.3, 6.1, 6.2 (renamed from the unnumbered *Input ergonomics* subsection, with the 2026-12-02 mapping retained), 7.1, 7.2, 9.4, 9.5, 10.1 (numbered the existing creature-interaction subsection), 10.2, 12.4 and 12.5; updated §13.1–13.3. All new mechanics, bindings, arbitration rules and evaluation checkpoints are unapproved candidates or Strong Recommendations. Filename and major version retained so existing cross-references stay valid. No gameplay tests, new measurements, asset verification, canon or implementation approval.
- **v0.1 status update — 2026-12-03:** Recorded the *Presentation-First Combat Evaluation* approval and E1-A1 authorization boundary in §12.5 and §13.2. No candidate, evidence or other status change.
- **v0.1 status update — 2026-12-04:** Recorded E1 acceptance, the E1-A3 omission and Checkpoint B as the next planning priority in §12.5 and §13.2, with a status note in §13.3. No candidate mechanic approved; no new combat measurements.
- **v0.1 status update — 2026-12-04 (later):** Recorded the Checkpoint B milestone and B1 planning approvals in §13.3. No candidate, evidence or other status change.
- **v0.1 status update — 2026-12-06:** Recorded B1 acceptance as the working baseline in §13.3 and added §13.5 (two playtest-raised Experimental Ideas from Jason). No candidate promoted; no mechanic approved.
- Update on meaningful design approvals, playtest evidence, or a scoped asset/FIP decision. Do not record every brainstorm or replace historical assumptions without an explicit status note.

### 13.5 Playtest-raised candidates (B1, 2026-12-05)

**[Experimental]** Both ideas below were raised by Jason during B1 playtesting. At that time neither was approved, implemented or tuned. See §13.6 for the subsequent approval to compare them.

#### Direction-Relative Locomotion — candidate for B2 investigation
- **Origin:** Jason, 2026-12-05.
- **Status:** Experimental Idea.
- **Idea:** the King moves slightly slower backward than forward, relative to his maintained facing.
- **Not a focus penalty:** this should not be an arbitrary cost of enabling opponent focus. Under the current controls, backward locomotion normally occurs only during focus, because free-facing movement turns the King toward his travel direction. Future independent aiming (§6) could also create backward movement without focus.
- **Potential benefits:**
  - a natural distinction between holding an offensive orientation and turning to flee;
  - meaningful mobility trade-offs;
  - more physically believable locomotion;
  - tactical use of focus without adding controls.
- **[Open]** directional speed multipliers, interpolation between directions, lateral behavior, and interaction with attack commitment (§8). No numerical tuning is approved.

#### Context-Sensitive Evasion — candidate for B4 investigation
- **Origin:** Jason, 2026-12-05.
- **Status:** Experimental Idea.
- **Idea:** one evasion input, whose behavior depends on movement intent relative to facing:
  - neutral movement input: spot dodge;
  - free or forward movement: directional dodge roll;
  - backward movement relative to maintained facing: backstep.
- **Additional Creative Director recommendation, not part of Jason's proposal:** a lateral quickstep while maintaining facing.
- **Fit with approved direction:** must preserve *Balanced Hybrid Tactical Evasion* (2026-12-03). A spot dodge could offer timing-based protection without displacement; the directional actions provide physical escape and repositioning. Relates to §§9.2–9.4 and the E1 inspection's backstep preference.
- **[Open]**
  - protection windows and action recovery;
  - displacement, collision and lateral evasion;
  - diagonal classification;
  - shared cooldowns;
  - animation support;
  - repeated-use balance.

---

### 13.6 Pass 01 status reconciliation (2026-12-21)

- **§§5–6** — Explicit aim → valid toggled focus → meaningful movement → last facing. Manual aim preserves selection. Invalid focus clears without replacement. Contextual threat orientation and passive cursor steering are outside the baseline. Use the provisional six-action map in the [brief](../features/checkpoint_b_pass01_player_combat_control_expression.md). Omit wheel and LT-flick switching.
- **§§7–8** — Limited correction supersedes start-of-swing locking for this pass. Active direction is committed. Startup and eligible recovery can yield to evasion. Evade wins ready ties. Use one press per action and brief expiring buffers. Held repeat remains outside scope. Active weight and hit-stop require comparison.
- **§9** — Move to evade, or go backward from maintained facing at neutral whether focused or free. P007’s forward neutral and the last-travel fallback are superseded here. Keep brief protection, collision and recovery.
- **§§12–13.5** — Jason’s reduced backward movement under maintained aim or focus and contextual evade are approved for evaluation only. Test free/forward roll, backward backstep, lateral directional dodge and neutral spot dodge. Defer the separate lateral quickstep idea. No result, permanent mechanic or final value is implied. Preserve B1 and E1 evidence and the single-opponent boundary.

### 13.7 Checkpoint B acceptance (2026-12-22)

Quon accepted the combined experience after playing 02.2. The precedence in §13.6 now uses Hold in the saved duel. Manual aim preserves a valid held selection. Releasing the last focus input clears it. Toggle remains a comparison. Normal travel, reduced active movement, simple evasion and Slow Center are the saved choices. The beetle’s locked step is enemy movement only.

The [Decision Log](../GOLDKING_DECISION_LOG.md) defines the approval. The [Prototype Log](../GOLDKING_PROTOTYPE_LOG.md) records the difficulty rejection of 02.1 and subsequent evidence. No individual comparison, tuning value or broader scope is promoted here.

---

**Working principle:** Chats are the workshop. Project documents are the memory. Playable prototypes are the evidence.
