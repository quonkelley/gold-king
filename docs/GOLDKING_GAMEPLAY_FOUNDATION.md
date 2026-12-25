# GoldKing — Gameplay Foundation

**Status:** Working design document  
**Version:** 0.1  
**Last Updated:** 2026-12-22 (§9 Pass 02 investigation and Pass 02.2 acceptance), 2026-12-21 (§9: Checkpoint B development passes and Pass 01 authorization); 2026-12-06 (§9: B1 accepted as working baseline; B2 next for planning); 2026-12-05 (§9: B1 implementation authorization status update); 2026-12-04 (§9: added the *Checkpoint B — Core Combat Refinement* milestone and *B1 — Movement & Directional Control* planning direction); 2026-12-04 (§9: added the *Minimum Evaluable Presentation Acceptance & Working Baseline* Approved Direction; E1 closed, E1-A3 omitted, Checkpoint B next for planning); 2026-12-03 (§9: added the *Presentation-First Combat Evaluation* Approved Direction and E1-A1 authorization status); 2026-12-03 (§9: added the seven high-level combat interaction directions recorded 2026-12-03, reconciled the Current Investigation and Open Questions to separate approved principles from unresolved algorithms and tuning, and summarized the recommended combat-first evaluation approach; P007 evidence and MEP status unchanged); 2026-12-02 (§9: added the five high-level combat interaction directions approved 2026-12-02, the Combat Interaction Working Reference and asset production research cross-references, and qualified the Current Investigation and Open Questions status); 2026-12-01 (added §11 subsections for the 2026-12-01 treasure-discovery and mythology directions, replaced the completed *Anatomy of a Treasure Discovery* note, updated the §5 gold-powers status, and added cross-references in §2, §4, §8–§10); 2026-12-01 (documentation-only: added §1 Visual Development Working Reference cross-reference; approved presentation direction unchanged); 2026-11-29 (added §11 for the 2026-11-28 gold acquisition and treasure design directions; cross-references in §2, §4–§8, §10)\
**Purpose:** Capture approved gameplay/presentation direction while keeping unresolved systems clearly marked as open.  
**Note:** These decisions guide prototyping and may still change when playtesting reveals better answers.

**Authority:**
- `GOLDKING_DECISION_LOG.md` is the authority for decision status (Approved Direction, Prototype Assumption, Open Question, Deferred, Rejected). If this document and the Decision Log disagree, the Decision Log wins.
- `GOLDKING_PROTOTYPE_LOG.md` is the authority for prototype sequencing and findings.
- `GOLDKING_CONTEXT.md` is the authority for narrative/world canon.

---

## 1. Approved Direction: Presentation

GoldKing will use a **2.5D top-down presentation built from 3D environments and 2D characters**.

### Technical / Visual Direction
- The world and level geometry are fully 3D.
- Primary characters and enemies are represented with stylized 2D artwork/animation inside the 3D world.
- The camera uses a controlled top-down/elevated perspective.
- Normal gameplay does not use free camera rotation.
- Camera movement may be used selectively for framing, conversations, bosses, landmarks, or dramatic moments.

### Why This Direction Fits GoldKing
This format preserves strong combat readability, expressive character art, environmental depth, visible elevation, physical treasure and gold, exploration, secrets, authored visual composition, and a more manageable production scope than full 3D character production.

The goal is not to imitate Enter the Gungeon, The Binding of Isaac, or Cult of the Lamb mechanically. Those games are useful references for camera readability and presentation, but GoldKing should develop its own combat, exploration, world, and progression identity.

### Visual Development Working Reference

**Status: Creative exploration only (2026-12-01).** See `working/GOLDKING_ART_DIRECTION_WORKING_v0.1.md` for the initial artistic preferences, exploratory Gold King character brief, physique and costume investigations, and recommended visual development workflow. This reference builds on the approved 2.5D presentation, Expressive Adventure Combat (§9), and expressive-character direction (§11). It does not approve a final character design, art style, rendering technique, animation roster, asset production pipeline, or First Integrated Playable artwork scope. The approved presentation direction above remains unchanged.

---

## 2. Approved Direction: Level and World Feel

GoldKing should feel **more open and exploratory than a room-to-room dungeon crawler**.

### Exterior Spaces
Outdoor areas should communicate openness and physical geography. They may include branching paths, roads and trails, fields, forests, ruins, cliffs, caves, hidden locations, optional encounters, environmental storytelling, secrets and Easter eggs, and landmarks visible from a distance.

Outdoor exploration should not feel like a sequence of enclosed combat boxes.

Hidden paths, unusual landmarks, and difficult-to-reach locations are also where much of GoldKing's treasure hunting happens. Not every valuable discovery should be signposted (see §11). Mystery is layered throughout the world, with intensity varying by region and contrasting pockets within a region (Approved Direction, 2026-12-01; see §11); no specific region, biome, or location is approved.

### Interior Spaces
Interiors may become tighter and more structured when appropriate: temples, caves, castles, ruins, mines, houses, crypts, and other enclosed locations.

Interiors can use rooms, corridors, chambers, locked encounters, puzzles, or compact combat spaces without forcing the entire game into an Isaac-style room structure.

### Continuous Zones
Expeditions should generally feel like **continuous connected spaces** rather than isolated rooms linked by doors.

A zone may transition naturally through locations such as:

`road → forest → ruin exterior → temple interior → hidden chamber → boss/climax`

Combat can happen organically inside these spaces. Some encounters may temporarily lock or constrain the player, but this should be used intentionally rather than as the default structure of every encounter.

---

## 3. Approved Direction: World Structure

The current working structure is **hybrid** rather than open-world or board/tile-based.

The game should have a persistent larger world containing the Gold King's former kingdom, the settlement that grows after his exile, surrounding lands, distinct regions, mythological locations, settlements, roads, ruins, and eventually potentially other kingdoms or territories.

The player travels to destinations and undertakes expeditions within this larger world.

GoldKing will **not** use a For the King-style tile map as its primary world-navigation system.

---

## 4. Approved Direction: Expedition Identity

An expedition is a journey away from the player's persistent settlement in pursuit of goals such as gold, treasure, story objectives, characters, relics, powers, abilities, discoveries, or access to new locations.

The player accumulates unsecured wealth while away from home.

Acquiring wealth and successfully bringing it home are two complementary parts of the expedition experience (Approved Direction, 2026-11-28; see §11). How the return journey is made dangerous, and what happens to unsecured wealth on failure, remain unresolved.

Revisiting places should draw on a conceptual mix of permanent, renewable, and emergent discoveries rather than one universal reset rule (Approved Direction, 2026-12-01; see §11). A permanent discovery is not automatically a secured reward; the failure rule below is unchanged.

### Prototype Assumption: Losing Unsecured Gold and Treasure
*Status: Prototype Assumption (see Decision Log). Not finalized design.*

The current failure rule being tested:
- Gold carried during an expedition is unsecured.
- Ordinary treasure carried during an expedition is unsecured.
- Failing an expedition causes the player to lose the unsecured gold and ordinary treasure from that expedition.
- Previously secured settlement progression and wealth are not lost.

Prototype question: does losing the entire current haul create meaningful greed and extraction tension, or does it make failure feel excessively punishing?

**Open Questions:** unique relic and story-item behavior, recovery systems, voluntary retreat rules, mid-expedition banking, and whether upgrades can protect part of the haul.

---

## 5. Gold

### Approved Direction: Gold Is Central

Gold is intended to be one of the central gameplay systems rather than merely a currency.

- Gold is more than simple currency. It is a major source of desire, power, risk, and temptation, and connects to the game's themes of greed and "enough."
- The player actively seeks and collects large quantities of gold.
- The King's current amount of carried wealth should be communicated visually through animation, posture, appearance, sound, and/or carried treasure.

How gold is acquired follows the **layered approach** in §11 (Approved Direction, 2026-11-28): gold stays abundant and satisfying, but most substantial wealth comes from discoveries and accomplishments rather than coins scattered along paths. Scattered gold is a supporting method, not the primary source of wealth.

### Approved Direction: Gold Power With Wealth-Driven External Danger
*Status: Approved Direction (Decision Log, 2026-11-14), informed by P003.*

- Accumulating ordinary gold should remain highly desirable and contribute to the Gold King's increasing power.
- Greater accumulated wealth should also create the potential for greater **external** danger, attention, and vulnerability. This increasing exposure is the intended core downside of carrying more gold.
- Collecting ordinary gold should **not** automatically impair traversal. Automatic movement-speed penalties from ordinary gold are no longer the intended core downside.

How external danger works is unresolved: which enemies or entities respond to wealth, how threats escalate, how escalation is communicated, and how players respond. This direction does not define a dynamic-difficulty director, enemy-spawning formula, or threat meter.

**Superseded (2026-11-14):** the earlier *Gold Power vs. Burden* Prototype Assumption, under which more carried gold also created increasing physical burden. P003 tested it with automatic top-speed penalties. The results are recorded in the Prototype Log and the original assumption remains in the Decision Log as history.

### Prototype Assumption: Gold Spill & Theft
*Status: Prototype Assumption (see Decision Log). Tested in P004 as a single thief encounter (concluded 2026-11-14, outcome Iterate; see Prototype Log). Not finalized design.*

- Gold may spill when the King takes major hits.
- Certain enemies may steal or consume gold.

### Experimental Ideas (not approved)
- An optional gold-powered heavy form.
- Separate encumbrance from large treasures or equipment.
- Wealth states as playstyles (for example a tank-like heavy style and a faster high-damage light style).

### Supernatural Gold Powers / Midas-Inspired Gilding
*Status: Approved Direction for creative development at a high level only (approved by Quon, 2026-12-01; Decision Log, "Foundational Midas Influence & Gold Powers"). Specific powers and mechanics remain an Open Question / Future Prototype (Decision Log, "Midas-Inspired Gilding").*

The Greek myth of King Midas is GoldKing's original foundational inspiration. The golden touch and gold-related powers should receive meaningful creative development, along with recognizable mythological elements such as the river associated with washing away Midas's power. An active, player-wielded power, potentially a combat ability, is Quon's preferred avenue for future investigation.

Still open: who possesses the powers; their source, acquisition, and timing; what they do; duration and limits; whether carried wealth fuels them; combat and exploration interactions; economic effects; curse implications; and the river's identity and narrative role. Gilding, golden stasis, empowerment, shatter, and environmental transformation remain Experimental Ideas. Whether gold provides supernatural abilities, and whether a literal Midas-like curse exists, remain open narrative questions in `GOLDKING_CONTEXT.md`; no supernatural event, gift, curse, or power is canon. Supernatural powers and the approved ordinary-gold power / external-danger direction above are related investigations, not automatically the same mechanic. Detailed candidates are in `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §10.

The exact combat formulas, gold power scaling, threat mechanics, powers, and balancing are not finalized.

---

## 6. Approved Direction: Persistent Settlement

After exile, the Gold King begins from a small camp near the kingdom he once ruled.

The settlement is a **persistent progression and story hub**, not a city-builder or maintenance simulation.

Its primary functions are:
1. Permanent progression.
2. Story and character development.
3. Visible evidence of the player's accomplishments.

The player should not be required to perform routine settlement chores, manually manage workers, maintain hunger systems, assign production jobs, or constantly defend the base from random resource-loss events.

The settlement should grow primarily through major accomplishments, characters encountered during expeditions, meaningful investments, story progress, reputation/influence, and important development milestones.

Much of the ordinary growth of the settlement can happen automatically as people choose to live there.

### Clarification (2026-11-15): Light, Primarily Automated Settlement
*Status: Approved Direction (reaffirmed by Quon; see Decision Log, 2026-11-15). Clarifies the direction above; does not approve a city-builder.*

- The settlement begins as a modest camp and can gradually become more populated, impressive, comfortable, and functional.
- Growth is driven primarily by expedition accomplishments, discoveries, story progression, significant investments, and characters encountered.
- The player should experience the satisfaction of watching their home develop.
- Ordinary construction and population growth can happen automatically.
- The player should not routinely manage building placement, hunger, worker schedules, resource-production chains, or repetitive settlement chores.
- The settlement supports the expedition adventure rather than replacing it with a management simulator.
- Greater management depth may be reconsidered later only if there is a compelling gameplay reason.

### Experimental Ideas: Settlement Characters and Followers (not approved)
- Important characters discovered during expeditions could later join or contribute to the settlement.
- Specialists could unlock new services or gameplay opportunities.
- Followers could gradually arrive as the King's influence and accomplishments grow.
- A growing population could visibly communicate rising status and influence.
- Buildings and inhabitants could help the settlement feel alive and functional.

*Illustrative example only:* the player discovers a blacksmith during an expedition; after a relevant objective is completed, the blacksmith joins the settlement, a workshop becomes available automatically, and an equipment-related service opens without manual construction or management. **This is not an approved character, quest, building, or mechanic.**

Follower recruitment rules, NPC jobs, automated production, settlement layouts, building upgrades, and any castle progression sequence are not defined.

### Open Questions: Reputation, Influence, and Legendary Status
*Status Note (2026-11-28):* Quests, services, commercial opportunities, helping characters, and heroic accomplishments contributing to progression, and the King's growing opportunity for heroic or legendary recognition supporting the settlement's organic growth, are now Approved Direction (*Reward Variety & Heroic Prosperity*; see §11). The mechanics and communication below remain open.

Whether the King's growing status could be communicated through more followers, increased recognition, new opportunities, visible settlement development, influence or reputation, or heroism, renown, or legendary status.

"Reputation/influence" above names a possible growth driver only. No progression currency, reputation meter, faction system, or status formula is defined or approved.

Growing wealth, gaining power, attracting followers, earning loyalty, and becoming worthy of ruling remain distinct (see `GOLDKING_CONTEXT.md`). Settlement growth or a larger following should not be treated as proof of loyalty or redemption.

---

## 7. Approved Direction: Expedition ↔ Settlement Loop

GoldKing currently has two complementary gameplay phases.

### Expedition Phase
`Explore → Fight → Discover → Accumulate Gold → Become Stronger and More Exposed to Danger → Find Treasure/Relics/People → Decide Whether to Push Further → Return or Fail`

### Settlement Phase
`Return → Secure Haul → See What Changed → Interact With Characters → Invest/Unlock → Prepare → Choose Next Destination → Depart`

"Become Stronger and More Exposed to Danger" follows the 2026-11-14 Approved Direction in §5 (it previously read "Become Stronger/Heavier"); its exact mechanics are unresolved. "Return or Fail" depends on the Prototype Assumption in §4 and may change with prototype evidence. The two-phase structure itself is the approved direction.

Where treasure is placed, how hard it is to reach, and how valuable it is should deliberately shape the "Decide Whether to Push Further" and "Return" steps (Approved Direction, 2026-11-28; see §11).

The two phases should feed each other.

Expeditions should create reasons to care about returning home.

Settlement progression should create reasons to immediately want another expedition.

---

## 8. Approved Direction: Loot Philosophy

GoldKing should avoid a cluttered generic crafting-resource economy.

Primary expedition rewards currently fall into three broad categories:

### Gold
The common central resource and source of expedition power/risk.

### Treasure
Valuable objects that can be brought home, collected, displayed, sold, given away, or occasionally used in special ways.

### Relics / Special Items
Rare discoveries that matter because of their unique function rather than simply their sale price. They may affect story, mythology, powers, abilities, characters, world access, exploration, or permanent gameplay options.

Generic material inventories such as large quantities of wood, stone, leather, iron, etc. are currently discouraged unless a later mechanic creates a strong specific reason for them.

**Reward variety (Approved Direction, 2026-11-28; see §11):** gold stays central, but discoveries should also include valuable treasures, weapons and equipment, useful exploration or utility items, special items and relics, and knowledge or new opportunities. These examples sit within the categories above and do not add formal inventory categories. A weapon, utility item, or special discovery can be as exciting as a substantial fortune.

**Forms of value (Approved Direction, 2026-12-01; see §11):** a reward may matter for monetary, functional, informational, historical, personal, or mythological reasons. Ordinary gold, extraordinary gold, and mythological treasures can coexist conceptually. These are overlapping creative dimensions within the three categories above, not new inventory categories, currencies, or item fields.

---

## 9. Combat Identity

### Approved Direction: Expressive Adventure Combat
*Status: Approved Direction — high-level philosophy only (approved by Quon, 2026-11-27; Decision Log, "Expressive Adventure Combat Philosophy").*

- **Control before complexity.**
- Responsive and dependable movement and defensive fundamentals.
- Tactical positioning, timing, and readable encounters.
- Weapons should eventually create substantially different playstyles rather than only numerical upgrades.
- Creature behaviors should reflect their identities, motivations, and environments.
- Increasing wealth should contribute to power while potentially attracting external danger (see §5).
- Combat should be enjoyable independently of loot and progression rewards.

This philosophy does **not** approve a targeting algorithm, lock-on system, weapon roster, final input bindings, dodge timings, supernatural gold powers, or relic framework. No synergy framework, combat architecture, or implementation sequence is approved.

*Historical status note* — Earlier unresolved tables and investigation candidates below are dated snapshots. See the Pass 01 and Pass 02 directions at the end of §9 for current scope and authorization.

### Approved Direction: High-Level Combat Interaction Directions (2026-12-02)
*Status: Approved Direction — high-level only (approved by Quon; Decision Log, five entries dated 2026-12-02). These extend the philosophy above; they do not approve mechanics, values, or implementation.*

- **Responsive Attack Startup & Directional Commitment:** responsive startup with limited directional correction, brief directional commitment during the active strike, and meaningful recovery.
- **Fluid Movement & Weighted Strikes:** ordinary melee attacks preserve substantial player-driven movement, with limited movement commitment during the active strike and smooth restoration in recovery.
- **Skill-Based Combat Depth:** reward spacing, timing, positioning, enemy knowledge, and tactical decisions; approachable, without making indiscriminate repeated attacks consistently optimal.
- **Balanced Offensive & Defensive Combat:** both readable defense followed by punish opportunities and skillful offensive pressure, including appropriate interruption opportunities. Dodge-and-punish is the preferred starting interaction to investigate, not the only rhythm.
- **Responsive Tactical Evasion:** dependable, player-directed evasion that rewards positioning and timing, prioritizes evasion intent over attack orientation, and is not an unlimited universal escape.

Correction and commitment windows, cancellation, buffering, movement scaling, hit geometry, dodge rules and values, stagger/interruption rules, and weapon-specific behavior remain open.

### Approved Direction: Combat Interaction Directions (2026-12-03)
*Status: Approved Direction — high-level only (approved by Quon; Decision Log, seven entries dated 2026-12-03; the hybrid evasion discussion took place 2026-12-02). These extend the philosophy and the 2026-12-02 directions above; they do not approve mechanics, values, or implementation.*

| Approved high-level direction | Still unresolved (not approved) |
|---|---|
| **Balanced Hybrid Tactical Evasion:** meaningful physical displacement plus a brief damage-protection interval; both leaving the hit area and well-timed protection are legitimate; evasion supports repositioning and offensive follow-up; begin with a simple dodge-centered foundation. | Protection timing, dodge movement and distance, collision, neutral-input fallback, recovery, repeated evasion, special threat exceptions. Starting without stamina/block/parry is a recommended initial scope, not a rejection. |
| **Seamless Free Combat & Optional Opponent Focus:** free-directional combat is the foundation; deliberate optional focus supports committed confrontations without restricting movement, directional evasion, or responses to other threats. | Targeting implementation: acquisition, switching, release, input gestures, manual override, facing transitions, occlusion, UI. |
| **Player Intention & Spatially Honest Attacks:** deliberate intent takes precedence over automatic targeting; assistance improves control rather than overriding intent; attacks can hit multiple opponents when actual geometry permits, independently of focus. | Aim-assistance algorithm (activation, candidate scoring, correction limits, fallback) and hit processing (geometry, target eligibility, per-swing hit counts, obstruction). |
| **Readable Multi-Enemy Combat Pressure:** group encounters reward awareness, positioning, timing, and intelligent offense and defense; active, believable enemies without excessive or unreadable simultaneous pressure. | Enemy coordination, spacing, attack timing, threat overlap, disengagement, offscreen warnings, difficulty. No group coordinator, token framework, or creature behavior is approved. |
| **Intuitive Combat with Optional Precision:** ordinary combat is approachable without continuous manual aiming; deliberate directional aiming gives immediate additional control. | Contextual assistance, mouse aim semantics, stick deadzones, explicit aim activation, fallback. |
| **Input Method Parity & Ergonomics:** keyboard/mouse and controller offer equivalent gameplay capabilities through comfortable inputs; simultaneous movement, aiming, attacking, and evasion inform control design. | Bindings, remapping, focus gestures, held inputs, physical-device testing and comfort. |
| **Predictable Action Priority:** overlapping inputs resolve by player intention, defensive responsiveness, and meaningful commitment; cancellation and buffering support deliberate actions without unwanted queued sequences. | Exact priorities, phase boundaries, cancellation windows, buffer length and expiry, held inputs, attack follow-up, interaction conflicts. |

### Combat Interaction Working Reference
See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` for the reasoning behind these directions, P007 evidence and limitations, leading candidate mechanics, experimental interactions, minimum evaluable presentation needs, and the recommended combat-first evaluation approach. It is a working reference: decisions subsequently approved for Pass 01 are summarized below.

### Earlier Design Preferences (2026-11-15)
*Status: Quon's earlier preferences. Their broad intent is now carried by the approved philosophy above; the specific weapon/relic items below remain Experimental Ideas.*

> **Consistent, responsive movement and defensive fundamentals, with offensive combat styles that can change substantially depending on weapons, enemies, and environments.**

- Combat should balance fast, aggressive action with deliberate positioning and timing.
- Combat rhythm may vary with the equipped weapon and the area or encounter.
- GoldKing should remain a substantial action game: fighting, survival, dangerous encounters, obstacles, and dungeons.
- Strong interest in a hybrid of diverse weapons and relic combinations. *(Experimental Idea)*
- Weapons may significantly change attack patterns and fighting styles.
- Relics and special discoveries may modify weapons and produce interesting combinations. *(Experimental Idea)*
- The Gold King's personality should stay recognizable across builds; his greed, charisma, pride, and relationship with gold may inspire distinctive gameplay possibilities.

### Promising Prototype Evidence (P007)
**P007 (concluded 2026-11-17, Iterate):** facing derived from the opponent (lightweight target focus) gave Quon much greater perceived control and engagement than facing derived from movement. This is promising evidence that informs the approved philosophy; it is **not** a validated production mechanic. The targeting model, its controls, eight-direction precision, and all P007 timings and values remain Prototype Assumptions. Dodge feel and enemy readability could not be judged apart from placeholder presentation. See `GOLDKING_PROTOTYPE_LOG.md`.

### Current Investigation: Combat Controls & Interaction Model (2026-11-27)
*Status: Active design investigation. The high-level directions above (2026-12-02 and 2026-12-03) are approved; every mechanical detail below remains a leading candidate, Strong Recommendation, Experimental Idea, or Open Question — none is approved or authorized for development.*

*Status clarification (2026-12-03):* free-directional combat with optional focus, hybrid evasion, explicit-intent priority, multiple-target hits where geometry permits, readable group pressure, optional precision, input-method parity, and intention-led action priority are now approved at the high level. The items below are the mechanical questions that remain.

- Targeting implementation: focus acquisition, retention, deliberate switching, temporary manual override, release on invalidation, facing transitions, occlusion, and UI
- Aim precedence and assistance algorithm: explicit aim, then valid selected focus, then conservative contextual orientation, then predictable fallback *(leading candidate)*; separating travel direction, aim, focus, and displayed facing; continuous ground-plane geometry versus discrete sprite facings
- Hit processing: attack geometry, target eligibility, per-swing hit counts, obstruction
- Dodge rules: movement-directed dodging, neutral focused backstep, neutral unfocused fallback *(Experimental)*; protection timing, distance, collision, recovery, availability, and repeated evasion
- Attack movement amounts, phase timings, startup/recovery cancellation, and short expiring input buffering *(candidates; values uncalibrated)*; one attack per press initially, with hold-to-repeat as a comfort candidate
- Stagger, recoil, interruption, enemy threat preparation and recovery openings
- Enemy group behavior: simple local spacing and attack timing first; no coordinator unless evidence warrants it
- Keyboard/mouse and controller bindings *(provisional candidates only)*
- Action-conflict resolution rules *(candidates only)*

Recommended initial exclusions — stamina, blocking, parrying, perfect-dodge rewards, combo trees, defensive relics, supernatural combat powers, and an expanded weapon roster — are scope recommendations, not formal Deferred or Rejected decisions. P007 values remain Prototype Assumptions.

**Recommended evaluation approach (Strong Recommendation, 2026-12-03; not approved phases):** a combat-first sequence of checkpoints — A, Minimum Evaluable Presentation / E1 comparison against P007 placeholders; B, single-opponent interaction; C, two opponents, then three only if justified; D, an integrated adventure candidate — preferably in one reusable test scene. No prototype identifier (including P008) is assigned and no checkpoint is authorized. Asset findings and the combat design are to be reviewed together at a decision checkpoint before any playable development scope is approved. See the working reference §12.4.

A parallel investigation covers expressive prototype assets, inexpensive asset sourcing, reusable animation workflows, and minimum evaluable presentation (a Strong Recommendation; see the working reference §11). Supporting research: `research/GoldKing_Efficient_Game_Asset_Production_and_Animation_Pipeline_Research_v1.0.md` (2026-11-28; not approved direction, and its project-status snapshot does not override this document or the Decision Log). Temporary asset shortlists are candidates and the proposed asset experiments (including E1 and E2) are unapproved. The MEP / E1 question has been handed off to the parallel Asset Development & Art Pipeline conversation; its findings have not yet been brought back into the design documentation (2026-12-03). No asset pack, art tool, animation pipeline, animation architecture, or generative AI / commercial AI-art workflow is approved.

*Status note (2026-12-04):* The MEP / E1 findings have since been brought back, and checkpoint A is complete. E1-A1 and E1-A2 were done and accepted; E1-A3 was omitted (see the 2026-12-04 direction below). Pack selection for final art, E2, any animation pipeline and checkpoints B–D remain unapproved. The temporary E1 assets are a working baseline only.

### Approved Direction: Presentation-First Combat Evaluation (2026-12-03)
*Status: Approved Direction (approved by Quon, 2026-12-03; Decision Log, "Presentation-First Combat Evaluation").*

Before introducing substantial new combat mechanics, pursue a bounded Minimum Evaluable Presentation investigation on the existing P007 gameplay baseline, prioritizing free temporary character assets, truthful animation and combat feedback, and controlled human evaluation. **Authorized now:** E1-A1 only — asset suitability, permitted free asset acquisition ($0), inspection, and bounded technical compatibility testing. Full E1 integration, checkpoints B–D, candidate mechanics, asset selection, a permanent animation pipeline, and any prototype identifier require separate approval. P007 historical findings are unchanged.

*Status update (2026-12-04):* E1-A1 and E1-A2 are complete.

### Approved Direction: Minimum Evaluable Presentation Acceptance & Working Baseline (2026-12-04)
*Status: Approved Direction (approved by Quon, 2026-12-04; Decision Log, "Minimum Evaluable Presentation Acceptance & Working Baseline").*

- E1-A2 is accepted as a sufficient Minimum Evaluable Presentation for subsequent combat development.
- The improved temporary presentation (`game/prototypes/e1/e1_presentation.tscn`: the unchanged P007 gameplay with read-only stock-art adapters) is the primary working baseline. The original placeholder presentation is retained as a fallback and diagnostic reference.
- The separately proposed E1-A3 controlled comparison is omitted.
- **Evidence:** technical validation, static renders and Quon's qualitative visual inspection (five Good, four Acceptable, no blocking issues). Presentation benefits are **not** quantitatively validated.
- Future investigation candidates, not approved mechanics: a backstep in place of rolling, relaxed exploration locomotion, clearer attack preparation, movement responsiveness.
- This does not validate P007's combat mechanics or finalize the temporary assets.
- **Next planning priority:** Checkpoint B — Core Combat Refinement. Its scope and implementation are not approved.
- Record: `working/GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md` §§30–31.

*Status update (2026-12-04):* Quon approved the Checkpoint B milestone scope and the B1 planning direction (next subsection).

### Approved Direction: Checkpoint B — Core Combat Refinement (2026-12-04)
*Status: Approved Direction (approved by Quon, 2026-12-04; Decision Log, "Checkpoint B — Core Combat Refinement" and "B1 — Movement & Directional Control").*

- **Milestone:** a bounded single-opponent combat refinement on the E1 presentation baseline, in six playable increments within one milestone, not separate prototypes:
  - B1 Movement & Directional Control;
  - B2 Aiming & Opponent Focus;
  - B3 Attack Lifecycle & Weight;
  - B4 Tactical Evasion;
  - B5 Enemy Interaction & Combat Rhythm;
  - B6 Integrated Duel Evaluation.
- **B1 direction:** keep continuous analog movement, investigate responsiveness, separate gameplay direction from the displayed sprite direction, and improve visual directional stability without changing existing combat behavior.
  - Technical planning is authorized; implementation is not.
  - Proposed specification: `features/checkpoint_b1_movement_directional_control.md`.
  - *Status update (2026-12-05):* bounded B1 implementation and validation authorized (see that specification's Approval Record). The candidate movement profiles and hysteresis tolerance are for comparison testing, not approved tuning.
  - *Status update (2026-12-06):* **B1 accepted as the working baseline** (Decision Log, *B1 — Movement & Directional Control Acceptance and Working Baseline*). The scene for further combat refinement is `game/prototypes/checkpoint_b/combat_refinement.tscn`.
    - **Retained:** Existing tuning as the default (5 m/s, 80/120 m/s²); Balanced and Weighted as optional comparisons; directional separation; accumulated walk phase; provisional 8° hysteresis.
    - **Evidence:** positive keyboard feedback on Existing, and no perceived difference between profiles. Controller use and final tuning are unvalidated.
    - **Playtest-raised Experimental Ideas** (direction-relative locomotion, context-sensitive evasion): Combat Interaction working reference §13.5.

### Approved Direction: Checkpoint B Development Passes (recorded 2026-12-21)

- **Pass 01 — Player Combat Control & Expression:** B2 — Aiming & Opponent Focus, B3 — Attack Lifecycle & Weight, and B4 — Tactical Evasion.
- **Pass 02 — Enemy Interaction & Integrated Duel:** B5 — Enemy Interaction & Combat Rhythm and B6 — Integrated Duel Evaluation.

B2–B6 retain their original identifiers, design questions, learning objectives and validation requirements. Both passes are part of the single-opponent Checkpoint B milestone. See the current approval below.

### Pass 01 — Approved creative direction (2026-12-21)

Quon approved one player-control pass with B2–B4 as internal validation checkpoints. Retain Existing B1 movement, accumulated walk phase, provisional display hysteresis and E1 presentation. Earlier candidate lists describe the investigation at their dates.

**B2** uses natural movement or retained facing unless a valid selected focus or explicit aim takes priority. Explicit aim temporarily overrides toggled focus, which resumes if still valid. Never acquire automatically on loss. Use continuous attack geometry independently of eight-way display, with no enemy-based contextual steering or focus bonuses.

**B3** combines limited startup correction, active commitment, brief movement weight and smooth recovery. Evade can cancel startup and eligible recovery. A committed strike cannot turn or cancel. Evade wins simultaneous ready requests. Keep combat and interaction separate, movement player-driven and hit feedback faithful to geometry.

**B4** starts with a directional dodge and brief damage protection. Use movement intent, or backward travel from maintained facing at neutral. Respect collision and recovery. Both combat actions start once per press and use short expiring buffers.

The [Pass 01 brief](features/checkpoint_b_pass01_player_combat_control_expression.md) records provisional controls and the approved evaluations of backward movement, strike mobility, hit-stop, buffer timing and contextual evasion. Keep switching and lateral quicksteps deferred. The [Development Workflow](GOLDKING_DEVELOPMENT_WORKFLOW.md) governs bounded authorization and consolidated playtesting. Quon authorized bounded local B2–B4 implementation with the five review amendments. The subsequent authorization below covers B5–B6.

### Pass 02 — Enemy Interaction & Integrated Duel (2026-12-22)

Quon approved investigating readable contact, enemy commitment, offensive and defensive choices and visual roll weight in one reward-free duel. Preserve Pass 01.1 controls, optional precision and responsiveness. The [Pass 02 brief](features/checkpoint_b_pass02_enemy_interaction_integrated_duel.md) defines the bounded local experiment and human evaluation. The earlier Toggle gesture is retained for comparison.

### Accepted working single-opponent baseline • Pass 02.2 (2026-12-22)

Quon accepted the combined duel after playtesting. Run `game/prototypes/checkpoint_b/pass02.tscn` with F6. It carries forward Existing movement and player-directed attack commitment, with Hold focus and optional manual override. Early contact can interrupt the beetle once before a protected response. A locked step makes spacing matter. Timed evasion and walking out early both leave openings for deliberate counters.

Use the [Pass 02 brief](features/checkpoint_b_pass02_enemy_interaction_integrated_duel.md) to reproduce the settings and the [Prototype Log](GOLDKING_PROTOTYPE_LOG.md) for evidence and limitations. The configuration is a reference for future comparisons. No individual experiment, binding, temporary cue, tuning value or production architecture is finalized. Integration, additional enemies, checkpoints C–D, P008 and First Integrated Playable implementation remain unauthorized.

### Open Questions
Physical-device ergonomics, focus and aim thresholds, correction and recovery boundaries, exact buffer conflict policy, protection timing, displacement, collision readability, experiment results and production targeting remain open. Multi-opponent hit processing and enemy coordination remain outside Pass 01. Other open questions include stagger and interruption rules; weapon types, roster, and equipment slots; relic behavior and synergy rules; temporary vs. permanent combat abilities; weapon discovery and unlock rules; combat progression; enemy designs and balancing; combat presentation; gold-power implementation, supernatural gold powers, and Midas-inspired abilities (see §5; not canon). An active, potentially combat, gold power is a preferred avenue for future investigation (2026-12-01), not an approved ability or combat mechanic.

---

## 10. Expedition Milestones and Exploration
*Status: Experimental Ideas (2026-11-15). Supports the approved hybrid-world (§3) and continuous-zone (§2) directions; not approved mechanics.*

Possible layers of progression:
- Short-term milestones achievable within a single expedition.
- Medium-term milestones spanning multiple expeditions.
- Larger objectives involving several connected quests or expedition stages.
- Intermediate accomplishments contributing to larger rewards.

Possible reasons to explore:
- Distinct regions with different atmospheres, environments, enemies, discoveries, and gameplay challenges.
- Treasure, relics, unusual weapons, important characters, mythology, and folklore.

No biome list, region names, quest system, environmental mechanics, reward requirements, or milestone formulas are approved. Example region types raised in discussion are not world canon.

*Status Note (2026-11-28):* Hidden and knowledge-based treasure discovery, and treasure placement as an expedition-pacing tool, are now Approved Direction (see §11). The milestone layers and regional-variety ideas above remain Experimental Ideas.

*Status Note (2026-12-01):* Layered and regional mystery, the discovery iceberg, and the related creative principles are now Approved Direction (see §11). They do not approve the milestone layers, a region roster, or regional content above.

---

## 11. Gold & Treasure Acquisition and Treasure-Hunting Identity
*Status: Approved Direction — high-level creative direction only (approved 2026-11-28; Decision Log, six entries dated 2026-11-28; extended by the treasure-discovery and mythology entries dated 2026-12-01). Not Established Canon and not implementation authorization. Items marked Experimental, Open, or Deferred below keep those statuses.*

### Player Fantasies
- **Primary:** the **Fortune Builder** (accumulating wealth, growing powerful, rebuilding prosperity, visibly seeing the results) and the **Treasure Hunter** (discovering valuable objects, hidden locations, forgotten fortunes, and extraordinary secrets through adventure and curiosity). These receive the greatest creative emphasis.
- **Major supporting:** the **Adventurer** — overcoming enemies, mastering combat, surviving dangerous journeys, performing heroic deeds. Adventure and combat remain substantial parts of GoldKing (see §9).
- **Supporting pleasure:** the **Collector** — the immediate sensory satisfaction of gathering gold, items, and valuables. It supports the experience rather than dominating it; GoldKing should not become primarily a collectathon or a game about collecting every pickup in an environment.

The Gold King should be an expressive, animated, charismatic protagonist whose reactions add to the enjoyment of discovery and accomplishment. Reactions should be developed incrementally; roughly three to five reactions to common events is a potential starting scope, not an approved roster or requirement.

### Layered Acquisition
- Gold stays abundant, desirable, and satisfying to acquire, but wealth is **not** uniformly scattered or primarily collected as individual coins along paths.
- **Scattered gold is a supporting method:** occasional immediate satisfaction, rewarding movement and exploration, guiding players toward locations, landmarks, or larger discoveries, and providing environmental clues.
- **Substantial wealth** comes from chests, strongboxes, caches, guarded treasures, environmental discoveries, and earned rewards, and should generally require meaningful effort: exploration, combat, observation, environmental challenges, knowledge, preparation, or other accomplishments. Some easily accessible rewards remain for variety and immediate satisfaction.
- Reward opportunities are plentiful overall but vary considerably in accessibility, difficulty, frequency, and value: **an abundance of potential reward opportunities, not an abundance of effortless gold.**
- The layered approach has been selected. A scattered-only vs. concentrated-only vs. hybrid comparison was proposed during external design exploration but was never a repository specification or authorized prototype; future experiments should evaluate and refine the layered approach rather than reopen that comparison without a meaningful reason.
- P002's floating gold, automatic proximity collection, provisional pouch, and feedback implementation remain Prototype Assumptions (see the Prototype Log).

### Hidden and Knowledge-Based Discovery
- Treasure can be found through observation, curiosity, hidden or overlooked paths, unusual landmarks, difficult-to-reach locations, information from characters, and rumors, stories, and knowledge of the world.
- Not every valuable discovery should have obvious guidance. Scattered gold may sometimes lead the way, but investigating places with no gold trail or reward indicator should also pay off.
- Hidden treasures are relatively uncommon and vary in value. Chests and caches preserve anticipation and uncertainty about their contents; not every discovery needs a major payoff.
- Knowledgeable characters contribute to treasure hunting, potentially with different areas of expertise. The merchant is not the world's only source of information.

### Natural and Contextual Wealth
- Natural gold (rivers, caves, exposed deposits, other geographically appropriate places) should generally be **uncommon**. Widespread deposits in ordinary environments should be avoided; the current preference is for only one or two exceptionally gold-rich regions across the game (a preference, not a region count or world-map requirement).
- Light mining interactions may be explored, but GoldKing should not become a resource-gathering, mining, or refining game.
- Enemy-associated wealth should reflect a creature's identity, behavior, possessions, and environment. Not every defeated creature drops gold; creatures may carry, discover, steal, collect, abandon, or guard valuables. The approved Glimmer behavioral foundation is unchanged.

### Reward Variety and Heroic Prosperity
- Rewards include meaningful non-gold discoveries (see §8). Quests, services, commercial opportunities, helping characters, and heroic accomplishments contribute meaningfully to the King's progression, and he should increasingly have opportunities for heroic or legendary recognition that supports the settlement's organic growth (see §6).
- Wealth, power, influence, legendary accomplishments, trust, and worthiness to rule stay distinct (`GOLDKING_CONTEXT.md`). Becoming heroic or legendary does not mean the King has earned his former kingdom's trust or the throne. His desire to regain his original kingdom remains, and the settlement is not an intentional replacement kingdom.

### Treasure-Driven Expedition Pacing
- Treasure placement, accessibility, and significance are an **expedition-design tool**, shaping exploration motivation, navigation, curiosity, challenge, accomplishment, temptation to keep exploring, risk-versus-reward choices, and when to return home.
- Acquisition and successful return are complementary: substantial wealth generally involves meaningful challenge, and bringing it home may involve further danger, survival, navigation, or risk-management decisions. Not every acquisition or return needs to be difficult.
- Ordinary gold accumulation still does not automatically impair normal traversal (§5).

### Layered and Regional Mystery
*Approved Direction (Quon; Decision Log, 2026-12-01).*
- **Layered Mystery** is the foundation, **Regional Mystery** supplies variety, and occasional **Deep Mystery** adds significant hidden depth. Mystery intensity and complexity vary with each region's identity, and regions can contain contrasting pockets of mystery.
- The main adventure stays an accessible, exciting treasure-hunting action-adventure; players need not solve every mystery to enjoy it.
- Welcoming countryside and forbidden/haunted woodland moods are illustrative inspirations only. Treating mystery and danger as independent axes is a working lens, not a difficulty model.

### Discovery Iceberg and Diverse Treasure Challenges
*Approved Direction (Quon; Decision Log, 2026-12-01).*
- Pair accessible surface adventure with deeper optional discoveries, overlooked routes, knowledge connections, and occasional extraordinary revelations. Not every secret is marked or expected to be found.
- Hidden content is not automatically a poor investment because few players find it; judge each secret on its creative value, cost, reuse, and evidence. Do not build a second complete game beneath the visible one merely for depth.
- Vary forms and degrees of effort so different player strengths can succeed: combat, observation, navigation, knowledge, preparation, environmental challenges, strategic choices, and survival. Combat is substantial but not the only route to wealth.
- Rewards can carry monetary, functional, informational, historical, personal, and mythological value (see §8). Substantial rewards generally deserve meaningful effort; small pleasures, rare windfalls, and occasional less rewarding surprises preserve variety.
- **Creative development priority** (not a feature sequence): Overlooked Cache / Visible Promise, Rumored Treasure, Guarded Fortune / Living Treasure Trail, Impossible Hoard, and Mythological Windfall. Other archetypes remain valid candidates.
- The discovery lifecycle, mystery types, clue spectrum, modular encounter composition, and effort/reward heuristic in the working reference are Strong Recommendations, not binding requirements.

### Mixed Treasure Persistence
*Approved Direction — conceptual level (Quon; Decision Log, 2026-12-01).*
- Favor a mix of **permanent discoveries**, **renewable opportunities**, and **emergent discoveries** over one universal reset rule. Unique discoveries can stay meaningful across visits; appropriate ordinary wealth may replenish; new knowledge, circumstances, equipment, or overlooked routes can make revisits interesting.
- A permanent discovery does not mean its reward is secured or immune to loss. *Losing Unsecured Gold and Treasure* remains a Prototype Assumption (§4).

### Ordinary and Extraordinary Wealth
*Approved Direction — conceptual worldbuilding model (Quon; Decision Log, 2026-12-01). Not finalized supernatural canon.*
- **Ordinary gold** (natural and conventional wealth), **extraordinary gold** (produced, transformed, or influenced by unusual phenomena), and **mythological treasures** (significance beyond material or price; need not contain gold) can coexist and overlap. Not all gold needs a supernatural explanation.
- No new currency, inventory category, item metadata, or gold-type economy; the §8 loot categories are unchanged.

### Folklore Inspiration and Local Supernatural Consistency
*Approved Direction (Quon; Decision Log, 2026-12-01).*
- Deliberately draw on folklore, mythology, fables, and fantasy for creatures, treasures, characters, locations, and extraordinary wealth. Allusion, reinterpretation, and structural inspiration can coexist if they fit GoldKing's coherent world; treat culturally distinct traditions with care. Midas is foundational (see §5).
- Prefer understandable **local** supernatural rules over a universal magic system. Gameplay-critical behavior should be legible even when its origin stays mysterious.
- Creative principles: ground wonder in the world; favor local consistency; preserve wonder; make mythology playable; give wealth multiple meanings; keep gold desirable; protect the King's agency.
- The Sunseed and Glimmer directions keep their existing status boundaries.

Design patterns, the twelve-archetype library, mythological concepts, and legendary encounter exercises are in `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` (*GoldKing — Treasure Design & Discovery Framework*). Its archetypes, examples, and encounters are Experimental Ideas.

### Experimental Ideas (not approved)
Chest contents spilling into the environment for physical collection (physical chest rewards collected through proximity is a preferred candidate for investigation, not an approved mechanic); automatic or limited-radius attraction of released gold toward the King; light mining; pickaxe acquisition and use; specific Glimmer interactions with gold deposits or treasure caches; specific NPC knowledge specialties (for example commerce, treasure hunting, regional geography, natural gold sources, folklore, craftsmanship, local history); treasure-map interactions; unique supernatural sources of gold; legendary hoards; the King's expertise in identifying valuable objects; context-sensitive character reactions; specific treasure encounter archetypes; individual reward-delivery and discovery experiments; named mythological concepts, artifacts, and legendary encounters (for example the Golden Egg, Gilded Orchard, River of Fortune, Keeper's Hoard, and an Aesop-inspired storyteller); boss-associated hoards (a favored candidate for future boss-design investigation); Impossible Hoard time, threat, and journey pressure; specific gold-power expressions.

### Open Questions
Exact chest interaction mechanics; authored versus randomized chest contents; final gold collection and feedback behavior; reward distribution ratios; the gold and treasure economy; exact reward frequency and values; item persistence and inventory behavior; which treasures are permanent, renewable, or emergent, and respawn/replenishment rules; region roster and mystery density; individual supernatural rules and origins; wealth-driven threat escalation; extraction and failure rules; environmental clue design and secret accessibility; information delivery; specific character reactions and presentation; future prototype scope; First Integrated Playable scope.

### Deferred
Breakable environmental objects as reward sources (pending later testing); dedicated puzzle mechanics; complex mining, refining, and resource-gathering systems; expanded crafting systems; large-scale loot rarity or randomized stat systems unless later justified.

### Not Approved
A universal magic system or pantheon, a universal reset or respawn algorithm, a mystery meter, an encounter framework, a supernatural economy or ecology simulation, randomized loot tables, gambling mechanics, color-coded rarities, randomized stat rolls, equipment rarity frameworks, additional progression currencies, expanded crafting inventories, reputation meters, a treasure-map framework, a mining system, creature loot tables, automatic danger scaling, enemy-spawning formulas, forced return encounters, loss of all unsecured wealth as a final rule, an animation system or reaction roster, or a production loot architecture.

### Creative References
Useful ongoing references for treasure and adventure design. They inform discussion only; no reference game's mechanics are requirements for GoldKing.
- **Tunic** — environmental mysteries, hidden paths, knowledge-based discovery, curiosity, controlled-camera exploration. Of particular interest for future exploration and treasure encounter design.
- **Sea of Thieves** — treasure hunting, physical wealth, temptation, dangerous journeys, securing fortunes.
- **Enter the Gungeon** — exciting chest discoveries, meaningful items, combat mastery, gameplay-changing equipment.
- **Ratchet & Clank** — collection satisfaction, reward feedback, abundance, destruction, weapon variety, spending.
- **Jak and Daxter** — connected environments, adventure, layered rewards, character personality.

### Prototype Boundaries and Creative Investigation
- The P001–P007 cycle remains concluded; the First Integrated Playable remains in planning. Its implementation, scope, architecture, and asset pipeline are not authorized by these directions. No new prototype identifier, feature specification, or implementation task is created.
- Future treasure experiments should prioritize the layered approach. There is interest in more experiential prototypes with enough environmental presentation, recognizable treasure assets, animation, sound, and collection feedback to judge treasure discovery fairly. AI-assisted development may reduce implementation effort, but no AI workflow, asset-generation pipeline, asset pack, animation workflow, or expanded production scope is approved. Experiment scope remains subject to separate review and approval.
- **Completed creative investigation: *The Anatomy of a Treasure Discovery* (consolidated 2026-12-01).** Previously listed here as an upcoming investigation (2026-11-29 update) to explore reusable treasure encounter archetypes before selecting or authorizing any treasure-focused prototype. Its results are consolidated in `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` (*GoldKing — Treasure Design & Discovery Framework*), and the principles Quon approved are recorded in the Decision Log (2026-12-01) and summarized above. Its candidate experiments are not authorized: future treasure prototype planning, and its relationship to the First Integrated Playable, remain separate and unapproved. Gold-power details, the river's narrative role, boss-associated hoards, and storyteller development are reserved for dedicated future discussions. This is not a production milestone.

---

# Open Design Question: Procedural Generation

**No decision has been made yet about procedural level generation.**

Procedural generation is not required for GoldKing to function as a roguelite.

The primary concern is preserving memorable geography, authored exploration, environmental storytelling, hidden secrets, mythology, Easter eggs, and the sense that locations are real places in a coherent world.

### Current Strong Recommendation

Prototype **hand-authored zones first**.

If replayability later needs additional variation, consider procedural or systemic variation at a smaller scale rather than generating entire regions.

Potential variable elements could include enemy composition, treasure placement, optional encounters, events, elite enemies, weather or environmental conditions, minor route blockers/openings, reward opportunities, or selected modular side areas.

This approach can be summarized as:

> **Authored macro-world, variable micro-content.**

Whether GoldKing ultimately uses this hybrid approach, fully authored expeditions, or more extensive procedural generation should be decided after the core exploration/combat prototype is playable.

---

# Prototype Implication

`GOLDKING_PROTOTYPE_LOG.md` is the authority for prototype sequencing. The summary below reflects it and should not be treated as a separate plan.

Early prototypes are **incremental**. Each answers one primary design question and introduces systems separately:

1. **P001 — Player Movement & Controlled Camera**
2. **P002 — Gold Collection**
3. **P003 — Gold Power vs. Burden** (concluded 2026-11-14; led to the revised direction in §5)
4. **P004 — Gold Spill & Theft** (concluded 2026-11-14, Iterate)
5. **P005 — Mini Expedition / Extraction** (concluded 2026-11-15, Iterate)

**P006 — Meaningful Extraction Rewards** concluded on 2026-11-16 with outcome Iterate. The integrated expedition-to-settlement reward loop showed promise. See the Prototype Log for findings and limitations. Combat Foundation is the next recommended investigation; its scope and prototype number are not yet approved.

**Update 2026-11-16:** Quon approved **P007 — Combat Foundation** (`docs/features/p007_combat_foundation.md`) as the next prototype, and authorized its implementation. P007 is a standalone combat test; its timings and values are Prototype Assumptions, not combat rules. No human playtest result exists yet.

**Update 2026-11-16 (Iteration 1):** P007 Human Playtest 1 (Quon, developer) is recorded in the Prototype Log. Quon approved **P007 Iteration 1 — Lightweight Target Focus**, an A/B experiment comparing the original movement-based facing with a toggleable single-enemy target focus (spec §10). Target focus is an Experimental Idea under test, not an approved combat mechanic. P007 has no outcome yet.

**Update 2026-11-17:** **P007 — Combat Foundation** concluded with outcome **Iterate**. Movement-based facing caused substantial control friction in Human Playtest 1; in the Iteration 1 A/B comparison Quon strongly preferred lightweight target focus and reported much greater control and engagement (one developer tester, qualitative). Opponent-focused combat is a promising result, not an approved combat mechanic; see the Prototype Log for findings and limitations.

**Update 2026-11-17 — Foundational prototype cycle concluded.** P001–P007 form GoldKing's initial sequence of focused experiments. The next stage is **planning** a First Integrated Playable Experience (Approved Direction; Decision Log, 2026-11-17). Its content, architecture, and feature list are not yet approved. Scoped prototypes remain available for significant new uncertainties; not every feature needs its own prototype. The incremental sequence above is kept as history.

### P001 Scope

P001 tests only:
- Player movement
- The controlled top-down/elevated camera
- A 2D character inside a 3D environment
- Basic readability and spatial feel

P001 does **not** include combat, dodge, gold collection, treasure, enemies, Gilding, extraction, settlement systems, or procedural generation. Later prototype stages introduce those systems separately.

### Earlier Framing

An earlier version of this document proposed one combined first prototype: a small handcrafted continuous zone testing camera, presentation, movement, combat, gold collection, gold burden, exterior/interior space, branching exploration, a secret, a treasure, and voluntary extraction. That combined scope was replaced by the incremental sequence above. Much of it now corresponds to P005 and later work.

Early prototypes should **not** attempt procedural generation. The objective is to learn what a good GoldKing space feels like before attempting to generate variations of it.

---

# Current Design Principle

> **GoldKing should feel like an adventure through a real mythic world that happens to use roguelite systems—not like a randomized dungeon generator with a story wrapped around it.**
