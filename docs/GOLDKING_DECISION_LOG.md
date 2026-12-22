# GoldKing — Decision Log

**Status:** Active  
**Version:** 0.1  
**Created:** November 11, 2026  
**Last Consolidated:** 2026-11-27 (merged the 2026-11-22/23 narrative and early-adventure entries from the dated working copy; no decision status changed)  
**Last Updated:** 2026-12-22 (Pass 02 investigation, local authorization and Pass 02.2 working baseline acceptance), 2026-12-21 (Pass 01 direction, engineering assignments and bounded authorization); 2026-12-09 (added *GitHub-First Documentation & Knowledge Management* Approved Direction); 2026-12-06 (added *B1 — Movement & Directional Control Acceptance and Working Baseline*; Major Open Questions combat-presentation note updated); 2026-12-05 (added *Visual Feedback Capability Spike Closeout*: spike accepted as a bounded technical investigation; permanent tooling adoption Deferred); 2026-12-05 (status update on *B1 — Movement & Directional Control*: bounded implementation authorized); 2026-12-04 (added *Checkpoint B — Core Combat Refinement* and *B1 — Movement & Directional Control* Approved Directions; status update on *Minimum Evaluable Presentation Acceptance & Working Baseline*; Major Open Questions combat-presentation line updated); 2026-12-04 (added *Minimum Evaluable Presentation Acceptance & Working Baseline* Approved Direction: E1-A2 accepted, E1-A3 omitted; status update on *Presentation-First Combat Evaluation*; Major Open Questions combat-presentation line updated); 2026-12-03 (added *Presentation-First Combat Evaluation* Approved Direction authorizing the bounded E1-A1 asset suitability investigation; Major Open Questions combat-presentation line added); 2026-12-03 (added seven consolidated high-level combat Approved Direction entries from the Combat Controls & Interaction Model investigation: balanced hybrid tactical evasion, seamless free combat and optional opponent focus, player intention and spatially honest attacks, readable multi-enemy combat pressure, intuitive combat with optional precision, input-method parity and ergonomics, predictable action priority; dated status clarifications on the 2026-11-15, 2026-11-17, 2026-11-27, and 2026-12-02 *Responsive Tactical Evasion* entries; Major Open Questions combat lines updated); 2026-12-02 (added five consolidated high-level combat Approved Direction entries from the Combat Controls & Interaction Model investigation: responsive attack startup and directional commitment, fluid movement and weighted strikes, skill-based depth, balanced offense/defense, responsive tactical evasion; dated status clarifications on the 2026-11-15, 2026-11-17, and 2026-11-27 entries; Major Open Questions combat lines updated); 2026-12-01 (added seven consolidated Approved Direction entries from the *Anatomy of a Treasure Discovery* workshop: layered/regional mystery, discovery iceberg and diverse treasure challenges, folklore-inspired identity, mixed treasure persistence, foundational Midas influence and gold powers, ordinary/extraordinary wealth, local supernatural consistency; status note on *Midas-Inspired Gilding*); 2026-11-29 (added six 2026-11-28 Approved Direction entries on gold acquisition and treasure design: layered acquisition, hidden/knowledge-based discovery, contextual and natural wealth, reward variety and heroic prosperity, treasure-driven pacing, treasure-hunting player fantasy)

## Purpose

This document records important GoldKing design and production decisions, including why they were made, what previous ideas they affect, and what remains unresolved.

This document does **not** replace:

- `GOLDKING_CONTEXT.md` — Established Canon and narrative foundation
- `GOLDKING_GAMEPLAY_FOUNDATION.md` — Current gameplay/design foundation
- `GOLDKING_PROTOTYPE_LOG.md` — Evidence and findings from playable prototypes

The decision log exists primarily to answer:

> **What did we decide, why did we decide it, and is that decision still active?**

---

# Status Definitions

### Established Canon
Finalized narrative or world information treated as current project truth.

### Approved Direction
A design or production choice Quon or Jason has agreed to move forward with.

Approved Direction does not mean permanent. Prototype findings may justify revisiting it.

### Prototype Assumption
A mechanic or implementation intentionally being built to test an idea.

It should not be treated as finalized design until supported by playtesting.

### Strong Recommendation
A recommended direction that has not yet been approved.

### Open Question
Important issue that remains unresolved.

### Deferred
A decision intentionally postponed until the project has enough information to make it intelligently.

### Rejected
An idea that was considered and intentionally not pursued.

---

# Approved Decisions

## 2026-11-11 — 2.5D Top-Down Presentation

**Category:** Visual Direction / Gameplay Presentation

**Decision:**  
GoldKing will use a **2.5D top-down presentation with 3D environments and 2D characters**.

The terrain, structures, props, and level geometry will exist in 3D space. Primary characters and enemies will use stylized 2D artwork and animation inside that environment.

**Status:** Approved Direction

**Reasoning:**  
This approach preserves environmental depth, elevation, exploration, physical treasure, and strong visual composition while allowing expressive 2D character art.

It also avoids the larger production burden associated with creating, rigging, and animating the entire character cast in full 3D.

**Existing Decisions Affected:**  
Resolves the earlier exploration of pure 2D, full 3D, and hybrid presentation approaches.

**Questions Still Open:**

- Exact sprite/billboard implementation
- Character animation workflow
- Final rendering style
- Lighting and shadows for 2D characters
- Final proportions and visual style

---

## 2026-11-11 — Controlled Gameplay Camera

**Category:** Camera / Presentation

**Decision:**  
Normal gameplay will use a **controlled top-down/elevated camera** rather than free player-controlled camera rotation.

The camera may still pan, zoom, shift, or temporarily change framing for authored moments such as bosses, conversations, entrances, landmarks, and cinematics.

**Status:** Approved Direction

**Reasoning:**  
A controlled camera improves:

- Combat readability
- Gold and treasure readability
- Environmental composition
- Secret placement
- Level-design predictability
- Production scope

It also allows levels to be designed specifically around what the player can see.

**Existing Decisions Affected:**  
Supports the 2.5D presentation decision.

**Questions Still Open:**

- Perspective vs. orthographic projection
- Exact camera angle
- Exact camera distance
- Follow behavior
- Boss framing
- Conversation framing

---

## 2026-11-11 — Hybrid Persistent World Structure

**Category:** World Structure / Exploration

**Decision:**  
GoldKing will use a **hybrid persistent-world structure** rather than a giant seamless open world or a board/tile-based travel system.

The wider world should have recognizable geography containing regions, roads, settlements, ruins, mythological locations, the Gold King's former kingdom, and expedition destinations.

GoldKing will **not** use a `For the King`-style tile map as its primary navigation system.

**Status:** Approved Direction

**Reasoning:**  
The hybrid structure supports exploration and a believable world without requiring the small development team to create a massive seamless open world.

It also leaves room for roguelite systems without requiring the world itself to become a randomized dungeon.

**Existing Decisions Affected:**  
Rejects the previously discussed tile/board-based travel approach.

**Questions Still Open:**

- World-map presentation
- Destination selection
- Playable travel
- Fast travel
- Region scale
- How expeditions connect to the larger geography

---

## 2026-11-11 — Continuous, Open-Feeling Zones

**Category:** Level Design / Exploration

**Decision:**  
Explorable areas and expeditions should generally use **continuous connected spaces** rather than functioning primarily as sequences of isolated combat rooms.

Outdoor locations should feel genuinely open.

Interior locations may naturally become tighter, more structured, or more room-oriented where appropriate.

**Status:** Approved Direction

**Reasoning:**  
GoldKing should support:

- Exploration
- Hidden paths
- Secrets
- Easter eggs
- Mythology
- Environmental storytelling
- Optional encounters
- Landmarks
- Discovery

The world should feel like a place being explored rather than a collection of combat arenas connected by doors.

**Existing Decisions Affected:**  
Differentiates GoldKing structurally from games such as `The Binding of Isaac` and `Enter the Gungeon`.

**Questions Still Open:**

- Typical zone size
- Interior/exterior transitions
- Navigation systems
- Map UI
- Frequency of locked combat encounters
- How large individual expeditions should become

---

## 2026-11-11 — Roguelite Features Without Requiring Traditional Roguelite Level Structure

**Category:** Game Structure / Replayability

**Decision:**  
GoldKing can use **roguelite-inspired expedition, failure, risk/reward, and persistent-progression systems** while preserving authored exploration and a geographically coherent world.

The game does not need to imitate traditional randomized room-based roguelites.

**Status:** Approved Direction

**Reasoning:**  
This allows GoldKing to combine the replayability and progression strengths of roguelites with a stronger sense of world, adventure, discovery, and story.

**Existing Decisions Affected:**  
Clarifies the earlier idea of GoldKing becoming a roguelite.

**Questions Still Open:**

- How strongly the final game identifies as a roguelite
- Run length
- Temporary run upgrades
- Build crafting
- Reset rules
- Replay structure
- Degree of randomization

---

## 2026-11-11 — Persistent Settlement Without City-Builder Maintenance

**Category:** Progression / Settlement / Scope

**Decision:**  
After exile, the Gold King begins from a small makeshift camp near the kingdom he once ruled.

This location will function as a **persistent settlement, story, and progression hub**.

The settlement may visibly grow as the player progresses, but GoldKing will **not** become a traditional city-building or settlement-maintenance game.

The player should not routinely manage:

- Worker assignments
- Hunger
- Production chains
- Daily chores
- Building placement
- Resource queues
- Constant base defense
- NPC maintenance

**Status:** Approved Direction

**Reasoning:**  
Settlement growth can visually communicate the Gold King's rise from exile while supporting progression and story.

Deep management systems would compete with the core adventure fantasy and dramatically increase scope.

**Existing Decisions Affected:**  
Refines the original settlement-development concept.

**Questions Still Open:**

- Settlement progression stages
- Available structures
- Exact investment mechanics
- How much growth happens automatically
- Whether the settlement eventually becomes a town, stronghold, city, or kingdom

---

## 2026-11-11 — Expedition and Settlement Gameplay Loops

**Category:** Core Game Structure

**Decision:**  
GoldKing will currently be designed around two complementary gameplay phases.

### Expedition Loop

**Explore → Fight → Discover → Collect Gold/Treasure → Grow Stronger and More Burdened → Decide Whether to Push Further → Return or Fail**

### Settlement Loop

**Return → Secure Haul → See Changes → Interact With Characters → Invest/Unlock → Prepare → Choose Next Destination → Depart**

The settlement should provide a lower-pressure contrast to expeditions without becoming a chore-driven management game.

**Status:** Approved Direction

**Status Note (2026-11-12):** The two-phase structure is approved. The "Grow Stronger and More Burdened" and "Return or Fail" steps depend on the Prototype Assumptions *Gold Power vs. Burden* and *Losing Unsecured Gold and Treasure* below, and are not finalized mechanics.

**Status Note (2026-11-14):** Per *Gold Power With Wealth-Driven External Danger* (above), "More Burdened" now means greater exposure to external danger, attention, and vulnerability, not an automatic movement penalty from ordinary gold. The loop structure itself is unchanged.

**Reasoning:**  
The two loops can continuously feed one another.

Expeditions create discoveries, wealth, characters, and progression opportunities that make returning home exciting.

Settlement progression creates new abilities, opportunities, goals, and story developments that make the player want to leave again.

Games such as `Dave the Diver` and `Cult of the Lamb` are structural references for this complementary-loop philosophy, not templates to copy mechanically.

**Existing Decisions Affected:**  
Provides the current macro gameplay structure.

**Questions Still Open:**

- Typical length of each phase
- Exact return sequence
- Expedition selection
- Preparation systems
- Character progression
- Settlement investment options

---

## 2026-11-11 — Focused Expedition Loot Philosophy

**Category:** Loot / Economy / Scope

**Decision:**  
GoldKing should avoid a large generic crafting-resource economy.

The primary things brought back from expeditions should be:

### Gold

The central common form of wealth and a major gameplay resource.

### Treasure

Valuable and interesting discoveries that may contribute to wealth, collecting, display, decisions, or special interactions.

### Special Items / Relics

Items that matter because they contribute to things such as:

- Story
- Powers
- Abilities
- Characters
- Mythology
- Exploration
- World access
- Permanent progression

Generic bulk inventories of materials such as wood, stone, leather, herbs, and ore should only be introduced if a future mechanic provides a compelling reason for them.

**Status:** Approved Direction

**Reasoning:**  
A focused loot economy reinforces GoldKing's identity and avoids unnecessary crafting and inventory complexity.

**Existing Decisions Affected:**  
Narrows the earlier resource-management concept for the settlement.

**Questions Still Open:**

- Treasure selling
- Treasure collecting/display
- Relic categories
- Equipment loot
- Treasury mechanics
- Whether large treasures physically burden the player

**Status Note (2026-11-28):** The three broad categories above are unchanged. *Layered Gold & Treasure Acquisition* and *Reward Variety & Heroic Prosperity* (2026-11-28, below) add approved direction on how wealth is distributed and confirm that weapons, equipment, utility items, and knowledge can be meaningful expedition discoveries within this philosophy, without adding formal inventory categories. The equipment roster, inventory structure, and equipment-loot mechanics remain open.

---

## 2026-11-14 — Gold Power With Wealth-Driven External Danger

**Category:** Core Gameplay / Gold Systems / Risk and Reward

**Decision:**  
Accumulating ordinary gold should remain highly desirable and contribute to the Gold King's increasing power.

Greater accumulated wealth should also create the potential for greater external danger, attention, and vulnerability.

Automatic movement-speed penalties from accumulating ordinary gold are no longer the intended core downside.

**Status:** Approved Direction (approved by Quon, 2026-11-14, after reviewing P003)

**Reasoning:**  
P003 showed that speed penalties can create an enjoyable short-session trade-off, but raised concerns about long-expedition pacing, gold desirability, and encounter design.

Wealth-driven external danger provides another way to reinforce greed and temptation without making ordinary gold collection automatically impair traversal.

**Existing Decisions Affected:**
- Supersedes the automatic gold-based physical-burden part of the *Gold Power vs. Burden* Prototype Assumption below. That assumption is kept as historical evidence, not deleted.
- Supersedes the matching physical-burden wording in `GOLDKING_GAMEPLAY_FOUNDATION.md` §5 and §7.
- Clarifies the "Grow Stronger and More Burdened" step of the Expedition Loop (see its status note).
- Gold spill and theft remain Prototype Assumptions for P004.
- Narrative canon is unchanged.

**Evidence:** `GOLDKING_PROTOTYPE_LOG.md`, P003 (Playtests 1 and 2; outcome Iterate).

**Questions Still Open:**

- Exact gold power scaling
- Which enemies respond to accumulated wealth
- Whether thieves become more frequent or more aggressive
- How external threats escalate
- How threat escalation is communicated
- Whether environmental or mythological entities react to wealth
- How players mitigate or respond to threats
- Whether an optional gold-powered heavy form exists
- Whether large treasures or equipment create separate encumbrance

The optional gold-powered heavy form and treasure/equipment encumbrance are **Experimental Ideas**, not approved systems. This decision does not define a dynamic-difficulty director, enemy-spawning formula, or threat meter.

---

## 2026-11-15 — Light, Primarily Automated Settlement Progression

**Category:** Settlement Progression / Scope

**Decision:**  
GoldKing's current settlement direction remains light, primarily automated, and focused on supporting the expedition-action experience. Growth should visibly reflect the King's accomplishments without requiring routine construction or settlement maintenance.

**Status:** Approved Direction (reaffirmed by Quon, 2026-11-15)

**Reasoning:**  
The settlement should feel increasingly alive, impressive, personal, and functional while preserving adventure, exploration, and action as central gameplay activities.

**Existing Decisions Affected:**  
Clarifies and reaffirms *Persistent Settlement Without City-Builder Maintenance* (2026-11-11). Does not overturn the rejection of traditional city-builder maintenance. Details are in `GOLDKING_GAMEPLAY_FOUNDATION.md` §6.

Settlement characters/followers and specialist services are recorded there as **Experimental Ideas**; reputation, influence, and legendary status are **Open Questions**. Neither is approved by this decision.

**Questions Still Open:**

- Exact structures
- Followers
- Specialist services
- Progression stages
- Optional customization
- Whether greater management depth becomes desirable later

---

## 2026-11-15 — Immediate Prototype Priority: Extraction Rewards (P006)

**Category:** Production Priority / Prototype Sequencing

**Decision:**  
The next prototype investigation (P006) focuses on extraction rewards, before combat implementation begins.

Research question: does giving successfully extracted gold a meaningful, persistent benefit improve:

1. Extraction satisfaction
2. Motivation to begin another expedition
3. Return-or-continue decisions

These outcomes should be evaluated separately.

**Status:** Approved Direction (production/design priority, approved by Quon, 2026-11-15). This is **not** approval of a P006 feature specification.

**Reasoning:**  
P005 (Iterate) found that extraction was understood but the secured haul did not feel rewarding enough, and replay desire was moderate. The P005 closeout recommended investigating one meaningful benefit for extracted gold before expanding expedition size, enemy variety, or progression systems.

**Existing Decisions Affected:**  
Acts on the P005 Strong Recommendation (`GOLDKING_PROTOTYPE_LOG.md`, P005 §19). Does not change P005's outcome. No other decision changes.

**Strong Recommendations / Prototype candidates (not approved):**

- A visible growing hoard
- One settlement milestone

**Subsequent priority (Strong Recommendation, not authorized):** a combat-foundation experiment after P006. Its scope and prototype number are not set. Quon's current combat preferences are recorded in `GOLDKING_GAMEPLAY_FOUNDATION.md` §9 as unresolved exploration, not Approved Direction.

**Update 2026-11-16:** This combat-foundation experiment is now **P007 — Combat Foundation**. Quon approved its scope and feature specification (`docs/features/p007_combat_foundation.md`) and authorized implementation on 2026-11-16. Its tuning and mechanics remain Prototype Assumptions; §9 of the Gameplay Foundation is unchanged.

**Status clarification (2026-11-27):** The high-level combat philosophy has since been approved as Expressive Adventure Combat (see the 2026-11-27 entry below). Specific combat mechanics, targeting models, weapon implementations, and relic interactions remain experimental or unresolved.

**Status clarification (2026-12-02):** Five high-level combat directions covering attack startup/commitment, movement during attacks, skill, offense/defense balance, and evasion were approved later (see the 2026-12-02 entries). Specific mechanics remain unresolved.

**Update 2026-11-16 (Iteration 1):** After P007 Human Playtest 1, Quon approved **P007 Iteration 1 — Lightweight Target Focus** as a controlled experiment (spec §10). It narrows the spec's target-lock / aim-assist exclusion for that experiment only. Target focus remains an Experimental Idea; no targeting or combat direction is approved by this.

**Status clarification (2026-12-03):** Seven further high-level combat directions were recorded on 2026-12-03, including *Seamless Free Combat & Optional Opponent Focus*, which approves deliberate optional opponent focus at the level of design intent. P007 Iteration 1's focus implementation, controls, and ranges remain experimental evidence, not a validated mechanic.

**Questions Still Open:**

- The exact reward or benefit
- Thresholds
- Number of expeditions required
- Persistence implementation
- Milestone behavior

**Update 2026-11-17:** P007 concluded with outcome Iterate, and the foundational prototype cycle (P001–P007) concluded. See the 2026-11-17 decision below and the Prototype Log.

---

## 2026-11-17 — Transition to a First Integrated Playable Experience

**Category:** Production Priority / Development Workflow

**Decision:**  
Transition from the initial standalone-prototype cycle (P001–P007, concluded 2026-11-17) toward **planning** a First Integrated Playable Experience.

**Status:** Approved Direction (approved by Quon, 2026-11-17).

**Reasoning:**  
Existing prototypes provide enough promising groundwork to begin testing exploration, combat, treasure, extraction, settlement progression, and game feel together.

**Workflow direction:**

- Prefer larger, coherent playable milestones when combining established mechanics.
- Continue using scoped prototypes for significant new uncertainties.
- Introduce focused presentation and feedback work when necessary to evaluate gameplay meaningfully.
- Do not require production-level polish for every gameplay test.
- Preserve historical evidence and avoid treating experimental implementation details as permanent architecture.
- Allow implementation latitude within approved milestone boundaries while retaining explicit review for major changes.

**Scope boundary:**  
This decision authorizes **planning** the next milestone only. It does not authorize implementation and does not approve the First Integrated Playable's content, architecture, art pipeline, or feature list. No milestone specification or prototype identifier is assigned.

**Existing Decisions Affected:**  
Concludes the incremental prototype sequencing that began with P001 (`GOLDKING_PROTOTYPE_LOG.md`, *Foundational Prototype Cycle*). Does not change any P001–P007 outcome. The Prototype Log remains available for future focused prototypes.

**Not decided by this entry (remain Prototype Assumptions or Open Questions):**

- Opponent-focused combat is a promising experimental result from P007, not an Approved Direction.
- Eight-direction facing as the final combat model; the target-focus controls and acquisition/release ranges; sword timing, arc, reach, and damage; dodge timing and invulnerability; the Training Enemy's behavior and balance; current combat indicators and placeholder visuals; the current prototype scene and script architecture.

**Status clarification (2026-12-02):** The items above remain undecided. High-level directions for attack commitment, movement during attacks, and evasion were approved later (2026-12-02 entries) without approving any of these specific values, controls, or implementations.

**Status clarification (2026-12-03):** Seven further high-level directions were recorded on 2026-12-03 (hybrid evasion, free combat with optional opponent focus, player intention and spatially honest attacks, readable multi-enemy pressure, optional precision, input-method parity, and predictable action priority). Optional opponent focus is now an Approved Direction at the level of design intent, and the multiple-enemy targeting question above is narrowed accordingly. The specific values, controls, ranges, targeting model, and implementations listed above remain undecided.

**Questions Still Open:**

- The First Integrated Playable's scope, content, and success criteria
- Which prototype implementations are reused, rebuilt, or discarded
- How much presentation and feedback work the milestone needs to evaluate combat and game feel
- Combat targeting model for multiple enemies

---

## 2026-11-22 — Prophecy-Associated Rise and Succession of the Gold King's Father

**Category:** Narrative / Royal History / Protagonist Backstory

**Decision:**  
The Gold King's father came from humble origins, rose to kingship through an event associated with a prophecy, helped bring greater unity and prosperity to the realm, and subsequently passed the throne to his son, the Gold King.

**Status:** Established Canon (approved by Quon, 2026-11-22; broad narrative foundation).

**Reasoning:**  
This preserves a recognizable Midas/Gordias-inspired dynastic inheritance while giving the Gold King an emotionally significant legacy: his father gained a crown through an extraordinary rise and meaningful achievement, while the son inherited authority he later failed to exercise responsibly. The broad account provides a basis for future character and worldbuilding work without predetermining supernatural rules or the details of the rebellion.

**Existing Decisions Affected:**  
Adds an answer to `GOLDKING_CONTEXT.md`'s previous open question about how the Gold King became ruler. Preserves his established character, greed-driven neglect, justified overthrow, exile, and goal of reclaiming the kingdom. Does **not** approve the earlier brainstormed caravan occupation, detailed prophecy scene, divine patron, covenant, or catastrophe.

**Questions Still Open:**

- Father's name, exact background, personality, fate, and relationship with the Gold King
- Circumstances and timing of the Gold King's inheritance
- Prophecy wording, source, fulfillment, and historical variations
- Whether the father founded the current royal house or took over an existing line, and the specifics of that transition
- Any relationship between the prophecy and supernatural entities

---

## 2026-11-22 — Kingdom's Civilization Predates the Current Royal Dynasty

**Category:** Narrative / World History / Civilization

**Decision:**  
The kingdom's civilization and constituent communities existed before the present royal dynasty. The father's reign brought greater unity and prosperity to an existing society; he did not create its entire civilization from nothing.

**Status:** Established Canon (approved by Quon, 2026-11-22; broad narrative foundation).

**Reasoning:**  
This allows the setting to possess meaningful cultural history, institutions, and traditions independent of the protagonist's family. It makes the father's achievement more believable and preserves the population's autonomy and justified capacity to remove an unsuccessful ruler. It also leaves room for diverse local legends and wider mythological history.

**Existing Decisions Affected:**  
Expands narrative world history in `GOLDKING_CONTEXT.md`; consistent with the established rebellion and broader folklore/mythology inspiration. Does **not** canonize a crossroads economy, specific trades, a named ancient civilization, the timing of unification, or a particular form of government. No gameplay, world-structure, or settlement scope decisions change.

**Questions Still Open:**

- How the pre-dynastic communities governed themselves and interacted
- The conflict or circumstances that the father helped resolve
- How quickly prosperity increased, and what previous achievements enabled it
- Economic specialties, cultural traditions, festivals, and regional distinctions
- Which elements of the founding narrative are remembered as history versus legend

---

## 2026-11-22 — Founding Legend Framework and the Wanderer as Leading Mythological Figure

**Category:** Narrative / World History / Original Mythology

**Decision:**  
Develop the father's prophetic rise through an event involving meaningful action that helped people from divided communities cooperate. Treat the prophecy as becoming associated with his demonstrated character and accomplishments rather than replacing them. Develop a founding commitment between the ruler and the people who recognize him; explore an extraordinary supernatural witness without making the crown a blanket divine entitlement or an automatically enforced magical contract. Pursue **the Wanderer Between**, an ancient figure associated broadly with thresholds and transitions rather than solely with roads or commerce, as the **leading candidate** for that encounter. Preserve different mortal retellings of the legend. The Lady of Windfalls remains a separate speculative character, not a second founding deity.

**Status:** Approved Direction (approved by Quon, 2026-11-22, as a worldbuilding/narrative development approach; NOT finalized canon for a particular god or encounter).

**Later status clarification (2026-11-22):** The Wanderer's broad **character foundation** was subsequently approved as Established Canon (see the separate decision below); the exact encounter, prophecy, divine agreement, and effects on the rebellion remain open.

**Reasoning:**  
The founder's rise becomes meaningful through both human action and mythological interpretation, while the new royal house inherits social responsibilities rather than unconditional moral legitimacy. A threshold-associated figure can participate in the founding myth yet also support independent folklore, exploration, other cultures, and later story conflicts. This avoids a generic road guardian and leaves room for a supernatural character with independent motivations and flaws.

**Existing Decisions Affected:**  
Builds on the 2026-11-22 Established Canon of the father's humble, prophecy-associated rise and the civilization predating the dynasty. Does not revise the Gold King's greed-driven neglect, the justified rebellion, or current gameplay decisions. Earlier brainstormed divine punishment, a particular covenant, gates catastrophe, or exact prophecy are **not approved**.

**Questions Still Open:**

- The Wanderer's true nature and place within the wider supernatural world
- The motives, personality, limitations, and specific role of the figure in the encounter
- Whether the supernatural event itself, the actual encounter, and an ongoing royal relationship become Established Canon
- The precise prophecy, participants, site, monument, rituals, and how different accounts evolved
- Any actions by the Wanderer during the Gold King's decline, and the limits of divine intervention
- Whether an exact founding scene or divine agreement is ultimately approved

---

## 2026-11-22 — Wanderer Between: Foundational Mythological Character Canon

**Category:** Narrative / Original Mythology / Character

**Decision:**  
Establish the **Wanderer Between** (working title) as an ancient, independent supernatural being associated with thresholds, passage, and transformation. Its core characterization is curious, perceptive, mischievous, proud, and morally imperfect. It regards meaningful change as involving individual choice and prefers revealing possibilities to dictating outcomes; this is a conviction, **not** an absolute magical law. It became interested in the Gold King's father because his actions helped divided communities cooperate and opened possibilities for others. It is intrigued by the Gold King's ambition but troubled by the harm arising from his neglect, **not opposed to gold itself**. It can occupy the narrative role of critic, rival, reluctant ally, and recurring mystery without a predetermined plot outcome. Its folklore and influence extend beyond the royal dynasty and homeland.

**Status:** Established Canon (approved by Quon on 2026-11-22; broad character foundation, not a finalized plot or supernatural ruleset).

**Reasoning:**  
Gives GoldKing an original mythological being with independent interests and flaws, consistent with a world where supernatural forces exist beyond the protagonist. The father's meaningful choices remain central to his rise; the son's ambition and responsibility can generate a nuanced relationship with the Wanderer without turning greed into inherent evil. The being's own blind spots allow authentic disagreement rather than one-way moral instruction.

**Existing Decisions Affected:**  
Refines the **2026-11-22 Founding Legend Framework and Wanderer as Leading Mythological Figure** Approved Direction: the Wanderer is now canon as a **character foundation**, but that earlier decision's specific founding-scene exploration remains open. Builds upon the 2026-11-22 father/dynasty historical canon. Does not establish a covenant, a prophecy source, a magical passage system, a divine curse, a role in the uprising, gameplay powers, or required encounters.

**Questions Still Open:**

- True name, appearance, form, origin, position in the wider mythology, and limits of its supernatural influence
- Exact founding encounter and whether it directly witnessed the father's public commitment
- Source, wording, and fulfillment of the prophecy
- Whether there is an enforceable or symbolic bond between the dynasty and the Wanderer
- Whether, how, and with what moral consequences the Wanderer contributed to the crisis before the justified rebellion
- Specific appearances and relationship developments in the playable story; no guaranteed reconciliation or ending

---

## 2026-11-22 — First Crossing / Broken Crossing Narrative Development Direction

**Category:** Narrative / World History / Royal Downfall / Original Mythology

**Decision:**  
Pursue the *First Crossing* and *Broken Crossing* as **leading parallel story concepts**, not finalized historical events. The father's rise should be connected to a tangible act that helped people from divided communities cooperate, with a prophecy and potential supernatural witness adding mythological significance rather than replacing human achievement. Develop the son's fall as the contrasting consequence of repeated neglect, delayed public protection, and a grave but survivable crisis that makes removal from power justified. **Explore** the Wanderer warning the Gold King without compelling or magically overriding his choices as the leading divine-interaction model. Keep the events thematically resonant without requiring them to occur at the same location.

**Status:** Approved Direction (approved by Quon on 2026-11-22 following the proposed parallel framework). **Not Established Canon** for either detailed incident, any exact divine action, or the rebellion's final trigger.

**Reasoning:**  
Gives the kingdom's dynastic history and the King's fall connected emotional logic without reducing the father to a divinely installed savior or the Gold King to an evil ruler. Maintains the Wanderer's established conviction about choice and protects the people's agency and the King's responsibility. Leaves the wider mythology and specific story staging open for creative evaluation.

**Existing Decisions Affected:**  
Advances the 2026-11-22 Established Canon concerning the father's humble, prophecy-associated rise, the preexisting civilization, and the Wanderer's character foundation. Builds on the Approved Direction for the founding legend. Does **not** modify the core premise, the justified overthrow, the approved game-world structure, or the previously open status of divine intervention.

**Questions Still Open:**

- What supernatural sign, if any, was witnessed at the father's rise? Who caused it, if anyone?
- What exactly did the father publicly promise, and did the dynasty inherit formal obligations?
- Which tangible, repeatedly warned-about failures did the Gold King make, and what event broke public trust?
- What was the source of unusual danger; did the Wanderer contribute causally or only warn?
- How did organized political withdrawal of support lead to the canonically shown angry mob and exile?
- Exact geography, chronology, festival involvement, named characters, and which events the player ultimately learns or witnesses

---

## 2026-11-22 — Human Perspectives on the Rebellion and Post-Exile Continuity

**Category:** Narrative / Character Development / Political Aftermath

**Decision:** Develop the Gold King's downfall through the distinct perspectives of people who admired him, warned him, and suffered the consequences of his neglect. Continue assessing the *Lost Caravan* as the leading, non-final breaking-point scenario; explore credible political removal and the continued life of the kingdom under alternative leadership after exile. Preserve sympathetic characterization, the people's independent agency, and the possibility that former friends support deposition without hating the King.

**Status:** Approved Direction (Quon, 2026-11-22, approving the recommendations for the next narrative investigation). This approval authorizes creative development **only**; it does **not** establish the proposed incidents, characters, or successor government as canon.

**Reasoning:** Human perspectives make the established justified rebellion emotionally credible, expose the concrete consequences of deferred governance, and create possible recurring relationships as the King rebuilds trust and power through adventure. The living post-exile kingdom ensures reclamation is more than defeating a villain or retrieving a prize.

**Existing Decisions Affected:** Develops the Established Canon of a good-hearted but negligent Gold King, justified public overthrow, and exile; respects the prophecy-associated father/dynasty and Wanderer canon. Continues prior Approved Direction on First Crossing / Broken Crossing parallels and the Wanderer's possible non-coercive warning. Does not change the approved organic, light settlement-growth direction or authorize gameplay features.

**Questions Still Open:** Actual NPC identities and relationships; specific Lost Caravan events and losses; credible warnings and actions taken; military and civic involvement in the removal; motive and structure of the successor government; whether an old confidant, warden, or caravan survivor returns in the playable story; precise divine involvement; what must happen for forgiveness, reconciliation, or a return to the throne. The exact Lost Caravan crisis, any successor, and any founding promise remain non-canon.

---

## 2026-11-23 — Human Rebellion and Living Post-Exile Kingdom (Reaffirmed)

**Category:** Narrative / Characters / Political Aftermath

**Decision:** Continue developing the rebellion through the perspectives of a trusted former supporter, an official who warned the King, and a person directly harmed by his neglect. Explore the kingdom's continuing ability to govern and recover after exile, including a credible caretaker stewardship as the leading alternative to an automatic villainous usurper. Keep former allies' loyalties and reconciliations complicated; the King's eventual return must confront earned trust, not simply inherited claim or superior force.

**Status:** Approved Direction — Quon reaffirmed these narrative-development recommendations on 2026-11-23. This is approval of the approach to investigation, **not Established Canon** for a particular confidant, warden, survivor, steward, political institution, disaster, government, ending, or gameplay feature.

**Reasoning:** Deepens the already-established justified overthrow while allowing the original kingdom to retain agency and history. Enables the Gold King to remain sympathetic and treasure-loving without erasing the real consequences of his reign. A functioning successor government creates meaningful dramatic stakes for his desire to return.

**Existing Decisions Affected:** Reaffirms and builds on the 2026-11-22 Human Perspectives on the Rebellion and Post-Exile Continuity Approved Direction; remains consistent with the existing father, Wanderer and rebellion Established Canon and with the approved light, organic settlement growth. Does not replace any earlier narrative canon or change First Integrated Playable implementation authorization.

**Questions Still Open:** Whether the confidant is the caretaker steward; nature of preexisting regional/civic institutions; the exact removal process; duration and legitimacy of stewardship; degree of access to the old kingdom during exile; whether trust can be regained or the throne reclaimed; specific companions/characters; the Lost Caravan's final status; the Wanderer's involvement; consequences for unreconciled harmed citizens.

**Status Note (2026-11-23):** The question of whether the confidant is the caretaker steward was resolved later the same day by *Royal Confidant Becomes Interim Steward (Canon Approved)* below. The other open questions here remain open.

---

## 2026-11-23 — The Kingdom That Moved On (Narrative Direction Approved)

**Category:** Narrative / Political Aftermath / Character Relationships

**Decision:** Continue exploring a functioning post-exile kingdom with a caretaker stewardship supported by preexisting civic and regional institutions, and a trusted former royal confidant as the leading—but unfinalized—candidate to become steward. The King initially interprets the confidant's role in his removal as betrayal. His reputation may improve through expeditions and deeds, but fame, gold, and inherited authority do not automatically restore political trust. His new settlement grows organically rather than being an intentional effort to found a replacement kingdom.

**Status:** Approved Direction — Quon approved continuing the recommendations on 2026-11-23. This approves the exploration and narrative aims, **not Established Canon** for a specific person, governing structure, scene, outcome, access rule, or restoration of the throne.

**Reasoning:** A living, recovering kingdom and complicated personal loyalties make reclaiming the throne narratively meaningful without inventing an evil usurper. The interplay of the King's old and new communities can communicate responsibility and redemption through action while preserving his love of gold and the indie team's limited scope.

**Existing Decisions Affected:** Builds on established justified overthrow, the father's prophetic rise, the Wanderer's broad character canon, and earlier approved directions on human perspectives of rebellion and organic, light settlement growth. Does not change the approved playable structure or authorize implementation.

**Questions Still Open:** The confidant's identity and flaws; whether they are steward; legal/social authority of post-exile government; the Lost Caravan's actual events; specific involvement in the King's removal; exact possibility and terms of return; reconciliation; the Wanderer's role and any divine consequences.

**Development Note:** See `working/GOLDKING_ROYAL_CONFIDANT_WORKING_v0.1.md` for candidate character exploration. This is not an approval of that specific character proposal.

**Status Note (2026-11-23):** "Whether they are steward" was resolved as Established Canon by *Royal Confidant Becomes Interim Steward (Canon Approved)* below. This entry's other aims and open questions are unchanged.

---

## 2026-11-23 — Royal Confidant Becomes Interim Steward (Canon Approved)

**Category:** Narrative / Major Character / Political Aftermath / Governance

**Decision:** The Gold King had a trusted Royal Confidant who was both a close friend and a capable senior court administrator. They shared the King's appreciation for grand achievements and helped the kingdom prosper, but also increasingly enabled the King's neglect by managing or excusing his failures. When the continued damage to the kingdom became indefensible, the Confidant supported his removal. After his exile, **that same person becomes the kingdom's interim governing Steward**, with authority derived from the recognition and support of existing civic and regional institutions. The stewardship provides functional government, protection, and recovery rather than serving as a villainous usurpation. The King initially experiences the Confidant's actions as a personal betrayal; the Confidant still cares about him but does not believe affection alone warrants restoration.

**Status:** Established Canon — approved by Quon on 2026-11-23 (broad narrative and character foundation).

**Reasoning:** Gives the surviving kingdom a credible leader, connects the rebellion to a deeply personal relationship, avoids inventing an evil successor to justify the protagonist's ambitions, and gives the Confidant their own accountability for having enabled the King's behavior. Combining Confidant and Steward concentrates strong narrative value into a manageable cast for a small team. The King's pursuit of wealth and eventual return gain greater dramatic weight because the kingdom can recover without him.

**Existing Decisions Affected:** Resolves the earlier open choice between a combined Confidant/Steward and separate characters. Advances the 2026-11-23 Approved Direction on a living post-exile kingdom and credible caretaker government from exploratory candidate into broad canon. Preserves established Gold King personality, justified rebellion, angry-mob expulsion, father/dynasty history, and Wanderer foundation. No change to the approved light, organic camp or to implementation authorization. Prior working references that call the Confidant-as-Steward *unapproved* are superseded on this specific point only.

**Questions Still Open:** Name, identity, age, appearance, exact original court title and origins; precise political institutions and appointment/oversight process; who can remove or succeed the Steward; the definitive catastrophe and the Confidant's exact final confrontation with the King; the Steward's possible overcaution and independent goals; later meetings, forgiveness or reconciliation; whether the king reclaims the throne or the stewardship becomes permanent. The Warden and affected Caravan Leader remain experimental roles; the Lost Caravan disaster and any supernatural cause remain unapproved.

**Development Note:** Narrative canon only. This does not create gameplay feature authorization, a reputation system, a political simulation, settlement-management tasks, or a First Integrated Playable requirement. See the Royal Confidant working reference (`working/GOLDKING_ROYAL_CONFIDANT_WORKING_v0.1.md`) for earlier proposals; those not explicitly approved here remain exploratory.

---

## 2026-11-23 — Early Merchant Encounter and Practical Shop Access

**Category:** Narrative / Early Adventure / Expedition-to-Settlement Progression

**Decision:** Pursue an early encounter in which the exiled Gold King meets and helps or rescues an enterprising merchant, establishing a mutually beneficial relationship. The merchant is a leading candidate for an early recurring camp character and a clear narrative introduction to buying weapons and useful items. The King is pursuing wealth and does not deliberately set out to recruit followers or found a new kingdom. Continue exploring a compact series of connected early adventures, characters, and places around the outskirts and the developing camp.

**Status:** Approved Direction — Quon approved the merchant-led early-adventure direction on 2026-11-23; this is **not** Established Canon for a specific character, rescue scene, item roster, pricing, storefront, level sequence, or implemented system.

**Reasoning:** The merchant creates a warm, funny relationship between two people who genuinely appreciate treasure, offers an immediately legible reason to return to camp, and supports tangible equipment progression. It connects the established exile story to the approved expedition–settlement loop while keeping the camp's growth organic. P006 provides directional evidence that a functional merchant and meaningful spending were appreciated in the tested integrated loop, but did not isolate that element or establish production design.

**Existing Decisions Affected:** Builds on the established opening exile, the Gold King's desire for wealth and eventual return, the Confidant/Steward and still-functioning old kingdom, and the approved light settlement and expedition–settlement progression. Does not modify or authorize the First Integrated Playable's content, equipment architecture, combat roster, inventory, full economy, or quest implementation. P006's merchant, 20-gold First Sword, and shop remain prototype assumptions rather than permanent production specifications.

**Questions Still Open:** Merchant's name, identity, motives, commercial competence, previous misfortune, location and circumstances of rescue, how the merchant arrives at camp, whether the first purchase is a weapon or consumable, starter equipment, prices, selling behavior, loot risk and bank timing, connected starting region and expedition order, additional characters, first mythological clue, and what subset belongs in the First Integrated Playable.

**Scope clarification (documentation consolidation, 2026-11-27):** This direction does **not** approve a finalized merchant name or personality, a specific rescue quest, a permanent shop architecture, an equipment rarity system, an expanded inventory system, the proposed opening region, or a fixed sequence of three early adventures. Candidate content for those lives in `working/GOLDKING_EARLY_ADVENTURES_WORKING_v0.2.md` (renamed from v0.1 on 2026-11-27) as exploration only. *Status Note (2026-11-27):* the merchant's broad character and cooperative-recovery introduction were later approved — see *Merchant Character and Cooperative Introduction* below; the other non-approvals here stand.

---

## 2026-11-27 — Merchant Character and Cooperative Introduction

**Category:** Narrative / Supporting Character / Early Adventure

**Decision:** Develop the merchant as a capable, witty, resourceful, independent traveling entrepreneur whose business has suffered a significant setback. The merchant retains strong commercial instincts, confidence, ambition, and an interest in rare and valuable merchandise. The merchant is an ordinary mortal whose trade sometimes brings them into contact with unusual artifacts, folklore, and mythological mysteries. The King and merchant meet through cooperative recovery of endangered or stolen cargo. Both contribute meaningfully to the situation. Their relationship initially develops through mutual benefit and may grow into genuine friendship.

**Status:** Approved Direction — approved by Quon on 2026-11-27. Not Established Canon for a specific character.

**Reasoning:** Creates an entertaining foil to the King, supports equipment progression and organic camp growth, and gives the merchant motivations independent of the protagonist.

**Existing Decisions Affected:** Expands *Early Merchant Encounter and Practical Shop Access* (2026-11-23). That entry's scope clarification still applies except where this entry approves the merchant's broad character and the cooperative-recovery introduction.

**Questions Still Open:** Identity, name, appearance, precise business setback, merchandise, personality details, exact rescue circumstances, and eventual relationship development.

---

## 2026-11-27 — Sunseed Incident Creative Direction

**Category:** Early Adventure / Original Folklore / Treasure Design

**Decision:** Pursue an unusual golden object among the merchant's cargo as the leading explanation for the woodland creatures' interest in the merchandise. The leading experimental concept is the **Sunseed**: an apparently valuable artifact with deeper living or ecological significance. Explore how the King, merchant, and creatures recognize different forms of value in the same object.

**Status:** Approved Direction for creative development — approved by Quon on 2026-11-27. "Sunseed" is a working concept name, not Established Canon.

**Reasoning:** Connects treasure, curiosity, folklore, creature behavior, merchant characterization, and value versus price without undermining the desirability of gold.

**Existing Decisions Affected:** Builds on the approved merchant introduction and cooperative cargo-recovery direction (above).

**Questions Still Open:** Artifact name, appearance, origin, biology, supernatural properties, ecological relationship, ownership, and final resolution.

**Not approved by this entry:** The proposed naturally separating golden casing, the living seed, and a commercial compromise resolution remain **Experimental Ideas**, not canon.

---

## 2026-11-27 — Glimmer Creature and Waystation Encounter Direction

**Category:** Creature Design / Combat / Exploration / World Identity

**Decision:** Develop the **Glimmers** as woodland creatures associated with seed-gathering, scavenging, reflective objects, territorial behavior, and protection. Their behavior should reflect understandable natural motivations rather than existing solely to attack the player. Protective aggression is the leading first-combat behavior, supported by readable warnings and opportunities to evade and retaliate. Scavenging and retreat contribute to their broader identity. Retreat upon defeat is the preferred creative treatment for Glimmers. Develop the merchant encounter around a compact, connected waystation environment containing optional discoveries and cooperative cargo recovery without requiring an escort mission.

**Status:** Approved Direction for creative development — approved by Quon on 2026-11-27. "Glimmer" is a working species name, not final.

**Reasoning:** Allows one creature species to reinforce folklore, exploration, combat, treasure-driven danger, and environmental storytelling.

**Existing Decisions Affected:** Builds on the Sunseed Incident, the merchant introduction, *Continuous, Open-Feeling Zones* (2026-11-11), and *Gold Power With Wealth-Driven External Danger* (2026-11-14).

**Questions Still Open:** Final species name, anatomy, ecology, attack patterns, combat timings, enemy AI, wealth-sensitive behavior, exact encounter design, and production implementation.

**Not approved by this entry:** Wealth-sensitive Glimmer behavior remains an **Experimental Idea** for future testing.

---

## 2026-11-27 — Adventure 01 Working Creative Blueprint

**Category:** Early Adventure / Narrative Experience / Progression

**Decision:** Adopt **A Very Profitable Rescue** as the working creative blueprint for GoldKing's opening adventure. The intended experience includes:

1. The King's exile and initial exploration.
2. First gold discovery and optional treasure exploration.
3. Establishment of a makeshift roadside camp.
4. Acquisition of basic equipment.
5. Exploration of a woodland trading road.
6. Encountering the merchant and scattered cargo.
7. Cooperative cargo recovery at an old waystation.
8. A Sunseed-related mythological discovery.
9. Return to camp and establishment of a merchant stall.
10. A meaningful equipment purchase.
11. A hook toward a subsequent expedition.

**Status:** Approved Direction — approved by Quon on 2026-11-27.

**Reasoning:** Naturally connects the protagonist's narrative, exploration, combat, treasure, mythology, organic settlement growth, and meaningful equipment progression.

**Existing Decisions Affected:** Develops the approved early merchant direction, the Sunseed and Glimmer investigations, and *Expedition and Settlement Gameplay Loops* (2026-11-11). Does not change *Transition to a First Integrated Playable Experience* (2026-11-17): planning remains authorized; the milestone's scope, specification, and implementation remain unauthorized.

**Questions Still Open:** Exact story staging, dialogue, starting weapon, Sunseed resolution, geographic layout, encounter balancing, prices, equipment effects, failure rules, and subsequent expedition details.

**Scope boundary:** This is approval of a working creative experience, not finalized canon for every scene, a production quest specification, or implementation authorization. Candidate details live in `working/GOLDKING_EARLY_ADVENTURES_WORKING_v0.2.md` as exploration only.

---

## 2026-11-27 — Expressive Adventure Combat Philosophy

**Category:** Gameplay / Combat Identity / Design Philosophy

**Decision:** Pursue **Expressive Adventure Combat** as GoldKing's guiding combat philosophy. The approved principles are:

- Control before complexity.
- Responsive and dependable movement and defensive fundamentals.
- Tactical positioning, timing, and readable encounters.
- Weapons should eventually create substantially different playstyles rather than only numerical upgrades.
- Creature behaviors should reflect their identities, motivations, and environments.
- Increasing wealth should contribute to power while potentially attracting external danger.
- Combat should be enjoyable independently of loot and progression rewards.

**Status:** Approved Direction — approved by Quon on 2026-11-27 (high-level philosophy only).

**Reasoning:** Establishes a consistent combat foundation while allowing equipment, creatures, accumulated wealth, and future discoveries to create varied combat experiences.

**Existing Decisions Affected:** Advances Gameplay Foundation §9 from experimental combat preferences to an approved high-level combat philosophy. Builds on P007's promising opponent-focused combat findings and *Gold Power With Wealth-Driven External Danger* (2026-11-14). The 2026-11-17 entry's list of combat details that remain undecided is unchanged.

**Questions Still Open:** Exact controls, movement-independent aiming, targeting model, aim assistance, target switching, multiple-enemy interaction, dodge behavior, attack commitment, input buffering, weapon roster, relic interactions, gold-power implementation, and combat presentation.

**Not approved by this entry:** P007's target-focus implementation remains experimental evidence, not a validated production mechanic. No targeting algorithm, lock-on system, weapon roster, final input bindings, dodge timings, supernatural gold powers, or relic framework is approved.

**Current investigation (2026-11-27):** The active design investigation is the **Combat Controls & Interaction Model** — independent movement and attack direction; direct directional aiming versus explicit opponent focus; conservative automatic aiming assistance; target acquisition, switching, and release; multi-enemy attack geometry; directional and neutral-input dodge behavior; attack commitment, cancellation, and input buffering; keyboard/mouse and controller parity; sprite facing versus actual attack geometry. Each remains a Strong Recommendation, Experimental Idea, or Open Question as recorded in Gameplay Foundation §9. A parallel investigation covers expressive prototype assets, inexpensive asset sourcing, reusable animation workflows, and minimum evaluable presentation; no asset pack, art tool, animation pipeline, or generative AI workflow is approved.

**Status clarification (2026-12-02):** Following this investigation, five high-level directions were approved: *Responsive Attack Startup & Directional Commitment*, *Fluid Movement & Weighted Strikes*, *Skill-Based Combat Depth*, *Balanced Offensive & Defensive Combat*, and *Responsive Tactical Evasion* (2026-12-02 entries). They narrow the "attack commitment" and "dodge behavior" questions above to their mechanical details; they do not approve any targeting, aiming, dodge, cancellation, buffering, or input rule. The remaining investigation items keep their statuses. Investigation reference: `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md`.

**Status clarification (2026-12-03):** Seven further high-level directions were recorded on 2026-12-03: *Balanced Hybrid Tactical Evasion*, *Seamless Free Combat & Optional Opponent Focus*, *Player Intention & Spatially Honest Attacks*, *Readable Multi-Enemy Combat Pressure*, *Intuitive Combat with Optional Precision*, *Input Method Parity & Ergonomics*, and *Predictable Action Priority*. At the level of design intent they settle hybrid versus physical evasion, free-directional combat with optional focus, explicit-intent priority over automatic targeting, multiple-target hits where geometry permits, readable group pressure, optional precision, device parity, and intention-led action priority. Targeting and aim-assistance algorithms, acquisition/switching/release, hit processing, dodge rules and values, enemy coordination, input bindings, and cancellation/buffering/arbitration rules remain Strong Recommendations, Experimental Ideas, or Open Questions.

---

## 2026-11-28 — Layered Gold & Treasure Acquisition

**Category:** Core Gameplay / Loot / Exploration

**Decision:** GoldKing will pursue a **layered approach** to gold and treasure distribution.

Gold should remain abundant, desirable, and satisfying to acquire. However, wealth should not be uniformly scattered throughout environments or primarily acquired through collecting individual coins along paths.

Scattered gold remains a **supporting** acquisition method that can:

- Provide occasional immediate collection satisfaction.
- Reward movement and exploration.
- Guide players toward important locations, checkpoints, landmarks, or larger discoveries.
- Provide environmental clues.
- Supplement more substantial sources of wealth.

Chests, strongboxes, caches, guarded treasures, environmental discoveries, and earned rewards should provide opportunities to acquire more substantial wealth.

Reward opportunities should be plentiful overall but vary considerably in accessibility, difficulty, frequency, and value. Most substantial wealth should generally require meaningful effort, such as exploration, combat, observation, environmental challenges, knowledge, preparation, or other accomplishments. Some easily accessible rewards should remain to preserve variety and immediate satisfaction.

The intended experience is **an abundance of potential reward opportunities rather than an abundance of effortless gold**.

**Status:** Approved Direction — approved by Quon on 2026-11-28. Not Established Canon and not implementation authorization.

**Reasoning:** Preserves the satisfying collection interactions explored in P002 while strengthening GoldKing's treasure-hunting, adventure, challenge, and fortune-building identity.

**Existing Decisions Affected:** Builds on gold as a central and desirable gameplay resource (Gameplay Foundation §5), *Focused Expedition Loot Philosophy* (2026-11-11), *Continuous, Open-Feeling Zones* (2026-11-11), and *Gold Power With Wealth-Driven External Danger* (2026-11-14). Informed by the P002 Gold Collection findings (`GOLDKING_PROTOTYPE_LOG.md`), which are unchanged. P002's floating gold, automatic proximity collection, provisional pouch, and exact feedback implementation remain **Prototype Assumptions**.

**Selection note:** A comparison between exclusively scattered, concentrated, and hybrid treasure distribution was proposed as a creative experiment during external (ChatGPT-based) design exploration. It was never an approved repository feature specification, an authorized prototype, or an established gameplay mechanic, so no repository specification is superseded. With the layered/hybrid approach now selected as the Approved Direction, that comparison is no longer a recommended design-selection experiment. Future experiments should evaluate and refine layered treasure distribution rather than reopen the three-way comparison without a meaningful reason.

**Questions Still Open:** Gold distribution ratios, gold values, chest interaction mechanics, authored versus randomized chest contents, final pickup and feedback behavior, reward frequency, economy balancing, and environmental layouts.

**Not approved by this entry:** No distribution ratio, gold value, chest mechanic, pickup behavior, reward frequency, economy balance, environmental layout, or production loot architecture is finalized. Chest contents spilling into the environment for physical collection, automatic or limited-radius attraction of released gold toward the King, and individual reward-delivery experiments remain **Experimental Ideas**; physical chest rewards collected through proximity are a preferred candidate for investigation, not an approved mechanic. Breakable environmental objects as reward sources are **Deferred** pending later testing.

---

## 2026-11-28 — Hidden Treasure & Knowledge-Based Discovery

**Category:** Exploration / World Design / Discovery

**Decision:** Hidden treasure and knowledge-based treasure hunting are important components of GoldKing's exploration identity.

Players should encounter opportunities to discover treasure through:

- Environmental observation.
- Curiosity.
- Hidden or easily overlooked paths.
- Unusual landmarks.
- Difficult-to-reach locations.
- Information acquired from characters.
- Rumors, stories, and knowledge of the world.

Not every valuable discovery should be explicitly signposted. Scattered gold may occasionally guide players toward discoveries, but players should also be rewarded for investigating locations without obvious gold trails or reward indicators.

Hidden treasures should be relatively uncommon and vary in value. Chests and hidden caches should preserve anticipation and uncertainty about their contents. Discoveries may contain ordinary gold, valuable treasures, equipment, utility items, special items, or other meaningful rewards. Not every discovery needs to provide a major payoff.

Knowledgeable characters should contribute to treasure hunting, with different characters potentially possessing different areas of expertise. The merchant should not be the world's only source of information.

**Status:** Approved Direction — approved by Quon on 2026-11-28. Not Established Canon and not implementation authorization.

**Reasoning:** Supports curiosity, independent exploration, memorable discoveries, meaningful character interactions, and a world that rewards players for understanding it.

**Existing Decisions Affected:** Builds on *Continuous, Open-Feeling Zones* (2026-11-11), *Hybrid Persistent World Structure* (2026-11-11), the authored-exploration preference recorded under *Procedural Generation* (Deferred), *Early Merchant Encounter and Practical Shop Access* (2026-11-23), and *Adventure 01 Working Creative Blueprint* (2026-11-27). Does not add content to Adventure 01.

**Questions Still Open:** Exact hidden-treasure frequency, environmental clue design, character knowledge specialties, information delivery, treasure maps and rumor mechanics, authored versus randomized rewards, reward balancing, and secret accessibility.

**Not approved by this entry:** Possible character specialties (commerce, treasure hunting, regional geography, natural gold sources, folklore, craftsmanship, local history), specific NPC knowledge roles, and treasure-map interactions remain **Experimental Ideas**. Reward uncertainty is not approval of randomized loot tables, gambling mechanics, rarity systems, or a dedicated treasure-map framework. Dedicated puzzle mechanics are **Deferred** for later exploration.

---

## 2026-11-28 — Contextual Enemy and Natural Wealth

**Category:** Loot / Creature Design / World Identity

**Decision:** GoldKing should explore natural sources of gold and contextual enemy-associated wealth as meaningful acquisition methods.

Natural gold may be discovered in environments such as rivers, caves, exposed mineral deposits, and other geographically appropriate locations. Natural gold discoveries should generally be **uncommon**. Exceptionally gold-rich locations may exist, but widespread gold deposits throughout ordinary environments should be avoided. The current creative preference is for only a very small number of exceptionally gold-rich regions, potentially one or two across the game — a preference, not a finalized region count or world-map requirement.

Light mining interactions may be explored, but GoldKing should not become a resource-gathering, mining, or refining simulator.

Enemy-associated rewards should reflect the identity, behavior, possessions, and environment of the creature or enemy. Not every defeated creature should automatically provide gold. Creatures may carry, discover, steal, collect, abandon, or guard valuables rather than exclusively generating rewards upon defeat.

**Status:** Approved Direction — approved by Quon on 2026-11-28. Not Established Canon and not implementation authorization.

**Reasoning:** Gives wealth a more believable relationship with GoldKing's world while connecting exploration, combat, creature identity, and treasure discovery.

**Existing Decisions Affected:** Builds on *Focused Expedition Loot Philosophy* (2026-11-11), *Expressive Adventure Combat Philosophy* (2026-11-27; creature behaviors reflect identities, motivations, and environments), *Gold Power With Wealth-Driven External Danger* (2026-11-14), and *Glimmer Creature and Waystation Encounter Direction* (2026-11-27), whose approved behavioral foundation is unchanged. Consistent with the river-deposit and digging possibilities raised during P002 (`GOLDKING_PROTOTYPE_LOG.md`, P002 §17), which remain unapproved there.

**Questions Still Open:** Natural-gold frequency and presentation, which regions (if any) are exceptionally gold-rich, which creatures carry or guard what, and how contextual rewards are communicated.

**Experimental Ideas (not approved mechanics):** A reusable pickaxe purchased from the merchant or obtained through exploration; simple mining interactions that release collectible gold; loose natural gold nuggets; Glimmers guarding natural gold deposits or treasure caches; observing creature behavior to discover nearby wealth; different enemy types providing different contextual rewards; unique supernatural sources of gold; legendary hoards.

**Not approved by this entry:** This does not establish that all Glimmers guard gold, introduce creature loot tables, approve a mining system, or establish new supernatural or ecological canon. Complex mining, refining, and resource-gathering systems are **Deferred**.

---

## 2026-11-28 — Reward Variety & Heroic Prosperity

**Category:** Progression / Narrative / Loot

**Decision:** Gold must remain central to GoldKing, but it should not be the only meaningful reward players discover.

Expeditions, chests, hidden caches, encounters, and other accomplishments should provide opportunities to discover:

- Ordinary gold.
- Valuable treasures.
- Weapons and equipment.
- Useful exploration or utility items.
- Special items and relics.
- Knowledge and new opportunities.

These examples reinforce the existing approved loot philosophy rather than creating additional formal inventory categories. Finding a weapon, utility item, or special discovery should have the potential to be as exciting as finding a substantial fortune.

Quests, services, commercial opportunities, helping characters, and heroic or extraordinary accomplishments should contribute meaningfully to the King's progression. As his adventures continue, the King should increasingly have opportunities to become recognized for his accomplishments and develop a heroic or legendary reputation. This should support the organic growth of his settlement and following.

**Status:** Approved Direction — approved by Quon on 2026-11-28. Not Established Canon and not implementation authorization.

**Reasoning:** Connects adventure, wealth, combat, exploration, progression, character relationships, and the King's evolving role in the world. Reinforces the established theme of value versus price (`GOLDKING_CONTEXT.md`) by ensuring that not every meaningful discovery can be reduced to monetary value.

**Existing Decisions Affected:** Builds on *Focused Expedition Loot Philosophy* (2026-11-11), *Expedition and Settlement Gameplay Loops* (2026-11-11), *Light, Primarily Automated Settlement Progression* (2026-11-15), *Expressive Adventure Combat Philosophy* (2026-11-27), *Early Merchant Encounter and Practical Shop Access* (2026-11-23), and *Merchant Character and Cooperative Introduction* (2026-11-27). The Gold King's established desire to regain his original kingdom is unchanged.

**Narrative guardrails:** Preserve the distinction between wealth, power, influence, legendary accomplishments, trust, and worthiness to rule. Becoming wealthy, powerful, heroic, or legendary does not automatically mean the King has earned the trust of his former kingdom or deserves to reclaim the throne. Settlement growth should continue to develop organically rather than becoming an intentional effort to establish a replacement kingdom.

**Questions Still Open:** Item and equipment roster, inventory structure, item acquisition and persistence, loot presentation, merchant services, reputation and influence mechanics, and how legendary status is communicated.

**Not approved by this entry:** No color-coded item rarities, randomized stat rolls, equipment rarity framework, additional progression currency, expanded crafting inventory, or reputation meter. Expanded crafting systems and large-scale loot rarity or randomized stat systems are **Deferred** unless later justified. The King's expertise in identifying valuable objects remains an **Experimental Idea**.

---

## 2026-11-28 — Treasure-Driven Expedition Pacing

**Category:** Level Design / Core Gameplay / Expedition Design

**Decision:** The placement, accessibility, and significance of gold and treasure should deliberately influence expedition design and pacing.

Treasure distribution should contribute to:

- Exploration motivation.
- Environmental navigation.
- Curiosity and discovery.
- Combat and environmental challenges.
- Feelings of accomplishment.
- Wealth accumulation.
- Temptation to continue exploring.
- Risk-versus-reward decisions.
- Decisions about when to return home.

The acquisition and protection of wealth form two complementary aspects of the adventure. Obtaining substantial wealth should generally involve meaningful challenges. Successfully bringing accumulated wealth home should also contribute to the expedition experience and may involve additional danger, survival, navigation, or risk-management decisions. Preserve variety: not every treasure acquisition or return journey needs to be difficult.

**Status:** Approved Direction — approved by Quon on 2026-11-28. Not Established Canon and not implementation authorization.

**Reasoning:** Reinforces the approved relationship between wealth, increasing power, external danger, temptation, and satisfying homecoming. Gold and treasure placement should be treated as an important expedition-design tool rather than simply a reward-distribution task.

**Existing Decisions Affected:** Builds on *Expedition and Settlement Gameplay Loops* (2026-11-11), *Gold Power With Wealth-Driven External Danger* (2026-11-14), *Continuous, Open-Feeling Zones* (2026-11-11), and *Focused Expedition Loot Philosophy* (2026-11-11). The 2026-11-14 direction that ordinary gold accumulation does not automatically impair normal traversal is unchanged. *Losing Unsecured Gold and Treasure* remains a Prototype Assumption.

**Questions Still Open:** Exact expedition pacing, reward density, threat escalation, acquisition and return difficulty, gold power scaling, extraction rules, failure consequences, and unsecured loot behavior.

**Not approved by this entry:** No automatic danger scaling, enemy-spawning formula, forced return encounter, or loss of all unsecured wealth is finalized.

---

## 2026-11-28 — Treasure-Hunting Player Fantasy & Expressive Character Direction

**Category:** Creative Direction / Gameplay Identity / Character Presentation

**Decision:** GoldKing's treasure and adventure experience should prioritize the following complementary player fantasies.

**Primary fantasies:**

- **The Fortune Builder:** accumulating wealth, growing powerful, rebuilding prosperity, and visibly experiencing the results of accomplishments.
- **The Treasure Hunter:** discovering valuable objects, hidden locations, forgotten fortunes, and extraordinary secrets through adventure and curiosity.

**Major supporting fantasy:**

- **The Adventurer:** overcoming enemies, mastering combat, surviving dangerous journeys, performing heroic deeds, and earning rewards through skill and accomplishment.

**Supporting pleasure:**

- **The Collector:** enjoying the immediate sensory satisfaction of gathering gold, items, and valuables.

These fantasies should complement one another, with fortune building and treasure hunting receiving the greatest creative emphasis. GoldKing should not become primarily a collectathon or a game centered on collecting every individual pickup in an environment.

The Gold King should also be an expressive, animated, charismatic protagonist whose reactions contribute to the enjoyment of treasure discovery, accomplishment, and adventure. Character reactions should be developed incrementally rather than requiring an extensive animation system immediately. An initial set of approximately three to five reactions to common gameplay events is a potential starting scope, not an approved animation roster or implementation requirement.

**Status:** Approved Direction — approved by Quon on 2026-11-28. Not Established Canon and not implementation authorization.

**Reasoning:** Establishes a distinctive creative hierarchy for evaluating future reward systems, exploration mechanics, progression, and presentation. The King's personality should reinforce the player's enjoyment of wealth rather than exist exclusively within dialogue or cinematics.

**Existing Decisions Affected:** Builds on gold as a central gameplay resource (Gameplay Foundation §5), *Focused Expedition Loot Philosophy* (2026-11-11), *Expressive Adventure Combat Philosophy* (2026-11-27), the established Gold King characterization (`GOLDKING_CONTEXT.md`; unchanged), and *2.5D Top-Down Presentation* (2026-11-11).

**Questions Still Open:** Specific character reactions, animation and presentation requirements, context-sensitive dialogue, reaction frequency, reward presentation, and the final character art style and animation pipeline.

**Not approved by this entry:** No animation system, character design, reaction roster, asset pipeline, or production implementation. Context-sensitive character reactions remain an **Experimental Idea**.

---

## 2026-12-01 — Layered & Regional Mystery

**Category:** World Design / Exploration / Creative Identity

**Decision:** Use **Layered Mystery** as the foundation, **Regional Mystery** for variety, and occasional moments of **Deep Mystery**. Elements of mystery should exist throughout GoldKing, with intensity and complexity varying according to each region's identity. Much of the game remains an accessible, exciting treasure-hunting action-adventure with rewarding hidden depth; players need not solve every mystery to enjoy the main adventure. Regions can contain contrasting pockets of mystery. The Shire-like welcoming countryside and a forbidden/haunted forest are illustrative inspirations only, not approved locations or world-map commitments.

**Status:** Approved Direction — explicitly approved by Quon during the *Anatomy of a Treasure Discovery* workshop; recorded in this consolidated entry on 2026-12-01. Not Established Canon and not implementation authorization.

**Reasoning:** Supports curiosity, variety, regional personality, and optional depth without making the entire game puzzle-centric.

**Existing Decisions Affected:** Builds on *Continuous, Open-Feeling Zones* (2026-11-11), *Hybrid Persistent World Structure* (2026-11-11), *Hidden Treasure & Knowledge-Based Discovery* (2026-11-28), and *Treasure-Hunting Player Fantasy & Expressive Character Direction* (2026-11-28). Gameplay Foundation §10's milestone layers and regional-variety ideas remain Experimental Ideas.

**Questions Still Open:** Region roster, mystery density, clue complexity, navigation, accessibility, secret tracking, and relationships between mysteries and progression.

**Not approved by this entry:** Specific biomes, locations, a mystery meter, a required depth/content ratio, or dedicated puzzle mechanics (still **Deferred**). Treating mystery and danger as independent design axes is a useful working lens, not a formal difficulty model.

**Development Note:** The seven entries dated 2026-12-01 are an editorial grouping of approvals from the workshop (Parts II–V); the grouping does not assert that every workshop idea was approved. Supporting patterns and experimental examples are in `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` (*GoldKing — Treasure Design & Discovery Framework*; §4 for this entry).

---

## 2026-12-01 — Iceberg of Discovery & Diverse Treasure Challenges

**Category:** Exploration / Treasure Design / Production Philosophy

**Decision:** Pursue an **iceberg of discovery**: accessible surface-level adventure alongside deeper optional discoveries, overlooked routes, knowledge connections, and occasional extraordinary revelations. Not every secret is marked or expected to be found. Hidden content is not automatically a poor investment because most players may never discover it; evaluate its own creative value, cost, reuse, and evidence, and cut or rethink it when warranted. Avoid creating a second complete game beneath the visible experience merely to achieve depth.

Treasure encounters should vary forms and degrees of effort, allowing different player strengths to succeed: combat, observation, navigation, knowledge, preparation, environmental challenges, strategic choices, and survival. Rewards may have monetary, functional, informational, historical, personal, and mythological value. These are overlapping creative dimensions, not new inventory categories. Substantial rewards generally deserve meaningful effort, while small pleasures, rare windfalls, and occasional less rewarding surprises preserve variety.

Prioritize further creative development of the **Overlooked Cache / Visible Promise**, **Rumored Treasure**, **Guarded Fortune / Living Treasure Trail**, **Impossible Hoard**, and **Mythological Windfall** patterns. Preserve the other archetypes and the flexibility to integrate future patterns. This is a creative priority, not a feature sequence or architecture decision.

**Status:** Approved Direction — explicitly approved by Quon during the *Anatomy of a Treasure Discovery* workshop; recorded in this consolidated entry on 2026-12-01. Not Established Canon and not implementation authorization.

**Reasoning:** Rewards diverse playstyles, curiosity, learning, and accomplishment; reinforces the established value-versus-price theme (`GOLDKING_CONTEXT.md`) and prevents premature constraints on future encounters.

**Existing Decisions Affected:** Builds on *Layered Gold & Treasure Acquisition*, *Hidden Treasure & Knowledge-Based Discovery*, *Reward Variety & Heroic Prosperity*, *Treasure-Driven Expedition Pacing*, and *Treasure-Hunting Player Fantasy & Expressive Character Direction* (all 2026-11-28). The existing Gold / Treasure / Relics and Special Items loot categories are unchanged.

**Questions Still Open:** Effort/reward relationships, encounter frequencies, clue visibility, tracking, exact content, accessibility, and evaluation criteria for rare secrets.

**Not approved by this entry:** A mandatory seven-stage encounter structure, a reward formula, a completion-tracking policy, a fixed archetype roster, multiple mandatory routes per encounter, new mechanics, an encounter framework, or dedicated puzzles. The discovery lifecycle, mystery types, clue spectrum, modular encounter composition, and effort/reward heuristic are reusable working design guidance (Strong Recommendations), not binding feature requirements. Specific archetypes and examples remain **Experimental Ideas**.

**Development Note:** See `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §§3–7.

---

## 2026-12-01 — Folklore-Inspired Treasure & World Identity

**Category:** Creative Direction / Mythology / Worldbuilding / Treasure Design

**Decision:** Deliberately draw inspiration from existing folklore, mythology, fables, and fantasy when developing creatures, treasures, characters, locations, and extraordinary sources of wealth. Recognizable allusions, reinterpretations, and structurally inspired original ideas may coexist, provided they belong naturally in GoldKing's coherent world. Use existing traditions as creative resources rather than reinventing every premise, while giving larger encounters their own distinctive context and identity. Treat culturally distinct traditions with care.

**Status:** Approved Direction — explicitly approved by Quon during the *Anatomy of a Treasure Discovery* workshop; recorded in this consolidated entry on 2026-12-01. Not Established Canon and not implementation authorization.

**Reasoning:** Strengthens folklore identity and provides reusable inspiration for discoveries, worldbuilding, creature motivations, and meaningful rewards.

**Existing Decisions Affected:** Builds on the established folklore and mythology inspiration (`GOLDKING_CONTEXT.md`, Major Inspirations and Creative Guardrail 5), *Hidden Treasure & Knowledge-Based Discovery* (2026-11-28), *Contextual Enemy and Natural Wealth* (2026-11-28), and *Sunseed Incident Creative Direction* (2026-11-27), whose status boundaries are unchanged.

**Questions Still Open:** Specific adaptations, cultural influences, legends, artifacts, creature designs, local histories, and supernatural rules.

**Not approved by this entry:** The Golden Egg's properties or associated bird; an Aesop-inspired storyteller as a finalized character; the Gilded Orchard; the River of Fortune; a legendary hoard keeper; Fortune That Moves; Hammer of Hidden Wealth; Forgotten City; or any named deity, creature, region, quest, or artifact. These remain **Experimental Ideas**. Boss-associated Impossible Hoards are a favored candidate for future boss-design investigation, not an approved boss mechanic, roster, or production priority. Time, threat, and journey pressure are independent candidate ingredients.

**Development Note:** See `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §§9.1, 11–12.

---

## 2026-12-01 — Mixed Treasure Persistence

**Category:** Exploration / Replayability / Reward Design

**Decision:** Favor a conceptual mixture of **permanent discoveries**, **renewable opportunities**, and **emergent discoveries** rather than one universal reset rule. Unique discoveries may remain meaningful across visits; appropriate ordinary wealth may replenish; newly learned information, changed circumstances, new equipment, or overlooked routes may make revisits interesting. A permanent discovery does not automatically mean its reward is secured or immune to loss.

**Status:** Approved Direction (conceptual level) — approved by Quon during the *Anatomy of a Treasure Discovery* workshop; recorded in this consolidated entry on 2026-12-01. Not Established Canon and not implementation authorization.

**Reasoning:** Preserves significance and coherent authored geography while maintaining reasons to revisit and pursue new opportunities.

**Existing Decisions Affected:** Builds on *Hybrid Persistent World Structure* (2026-11-11), *Roguelite Features Without Requiring Traditional Roguelite Level Structure* (2026-11-11), *Layered Gold & Treasure Acquisition* (2026-11-28), and *Hidden Treasure & Knowledge-Based Discovery* (2026-11-28). *Losing Unsecured Gold and Treasure* remains a **Prototype Assumption**.

**Questions Still Open:** Which treasures use which behavior, respawn/replenishment, world-state changes, item persistence and ownership, unsuccessful expedition behavior, recovery, farming, and balancing.

**Not approved by this entry:** A universal reset algorithm, fixed respawn time, randomized content framework, save architecture, particular item-loss rules, or permanent protection of all unique loot.

**Development Note:** See `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §8.

---

## 2026-12-01 — Foundational Midas Influence & Gold Powers

**Category:** Creative Direction / Narrative / Supernatural Gameplay

**Decision:** The Greek myth of King Midas is the **original foundational inspiration** on which GoldKing's story is built. The King's greed, folly, and downfall deliberately draw from that mythology. The golden touch and gold-related powers should receive meaningful creative development, along with recognizable mythological elements such as the river associated with washing away Midas's power. Quon is particularly interested in the King wielding an active power, potentially a combat ability, as a preferred avenue for future investigation.

**Status:** Approved Direction for creative development — approved by Quon on 2026-12-01. Not Established Canon for specific supernatural events or powers, and not implementation authorization.

**Reasoning:** Connects the foundational myth to GoldKing's protagonist, desire for wealth, temptation, agency, exploration, and combat identity.

**Existing Decisions Affected:** Clarifies the Midas inspiration in `GOLDKING_CONTEXT.md` (Major Inspirations; creative provenance only). Builds on *Gold Power With Wealth-Driven External Danger* (2026-11-14), which is unchanged, and *Expressive Adventure Combat Philosophy* (2026-11-27). Advances *Midas-Inspired Gilding* (Open Question / Future Prototype, below) to an approved high-level creative direction while its specific mechanics remain open. Related to *Folklore-Inspired Treasure & World Identity* (2026-12-01).

**Questions Still Open:** Who possesses the powers; their source, acquisition, and timing; what the powers are and do; duration and limitations; whether carried wealth fuels them; combat/exploration interaction; economic effects; curse implications; and the river's precise identity, role, and narrative significance. These belong to a dedicated future powers discussion.

**Not approved by this entry:** Gilding, golden stasis, empowerment, shatter, exploration transformation, or any other specific power. No active ability is finalized, no supernatural gift/curse or origin event is canon, and no connection to the Wanderer or another deity is established. The King is not confirmed to acquire or wash away his own powers in a specific river. No scene or ending is approved. The established greed-driven neglect and justified overthrow are preserved: magical compulsion must not substitute for the King's responsibility, and he is not required to abandon his love of gold. The existing ordinary-gold power / external-danger direction is unchanged.

**Development Note:** See `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §10.

---

## 2026-12-01 — Ordinary & Extraordinary Wealth

**Category:** Worldbuilding / Treasure Design / Mythology

**Decision:** Pursue the conceptual coexistence of **ordinary gold** (natural and conventional wealth), **extraordinary gold** (produced, transformed, or influenced by unusual phenomena), and **mythological treasures** (objects whose significance can exceed their material composition or monetary value and may not contain gold). These distinctions can overlap and support different origins and meanings without requiring all gold to have one supernatural explanation.

**Status:** Approved Direction (conceptual worldbuilding model) — approved by Quon on 2026-12-01. Not finalized supernatural canon and not implementation authorization.

**Reasoning:** Supports coherent natural wealth, commerce, unusual treasures, folklore, creature relationships, and value beyond price.

**Existing Decisions Affected:** Builds on *Contextual Enemy and Natural Wealth* (2026-11-28), *Reward Variety & Heroic Prosperity* (2026-11-28), *Focused Expedition Loot Philosophy* (2026-11-11), and *Foundational Midas Influence & Gold Powers* (2026-12-01). The existing Gold / Treasure / Relics and Special Items loot categories remain unchanged.

**Questions Still Open:** Origins, exact material properties, whether and how ordinary gold interacts with supernatural abilities, market/economic implications, and the nature of individual treasures.

**Not approved by this entry:** New currencies, inventory categories, mandatory item metadata, a separate gold-type resource economy, specific gold-generating powers, or a cosmology. The six-origin lens (natural, biological, crafted, supernatural, historical, unknown) is creative guidance, not a finalized taxonomy.

**Development Note:** See `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §9.2.

---

## 2026-12-01 — Local Supernatural Consistency

**Category:** Mythology / Worldbuilding / Creative Philosophy

**Decision:** Favor understandable **local** supernatural rules for individual creatures, powers, treasures, and phenomena without requiring a universal magic system. Local consistency supports observation and learning; deeper origins can remain mysterious. Gameplay-critical behaviors should be legible even if their mythological origins are not fully understood.

Approved creative principles:

1. **Ground wonder in the world:** relate extraordinary treasures to environments, creatures, people, or history.
2. **Favor local consistency:** phenomena follow coherent local rules without a comprehensive universal magic system.
3. **Preserve wonder:** not every supernatural event needs a definitive explanation.
4. **Make mythology playable:** support discoveries, interactions, challenges, and rewards, not just lore entries.
5. **Give wealth multiple meanings:** creatures and civilizations may value the same object differently.
6. **Keep gold desirable:** supernatural wealth creates opportunities and is not inherently punitive.
7. **Protect the King's agency:** magic enriches his choices and development without erasing responsibility.

**Status:** Approved Direction — approved by Quon on 2026-12-01. Not Established Canon and not implementation authorization.

**Reasoning:** Supports a mysterious yet coherent world, meaningful player knowledge, gameplay clarity, thematic unity, and future creative flexibility.

**Existing Decisions Affected:** Builds on *Folklore-Inspired Treasure & World Identity* (2026-12-01), *Hidden Treasure & Knowledge-Based Discovery* (2026-11-28), *Ordinary & Extraordinary Wealth* (2026-12-01), *Sunseed Incident Creative Direction* (2026-11-27), and *Wanderer Between: Foundational Mythological Character Canon* (2026-11-22), which is unchanged. The Sunseed's and Glimmers' existing status boundaries are preserved.

**Questions Still Open:** Individual supernatural rules, origins, cosmology, exceptions, specific abilities, and how deeply each mystery is explained.

**Not approved by this entry:** A universal magic system, pantheon, supernatural economy/ecology simulation, or particular local rules. Authored folklore ecology before systemic simulation is a Strong Recommendation, not a finalized production method.

**Development Note:** See `working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md` §§9.3–9.5.

---

## 2026-12-02 — Responsive Attack Startup & Directional Commitment

**Category:** Combat / Controls & Interaction Model

**Decision:** Pursue responsive attack startup with limited directional correction, followed by brief directional commitment during the active strike. Preserve meaningful recovery without committing to specific cancellation or buffering rules.

**Status:** Approved Direction — high-level only. Approved by Quon during the Combat Controls & Interaction Model investigation; recorded in this consolidated entry on 2026-12-02. Individual approval dates are not independently established. Not implementation authorization.

**Reasoning:** Supports fluid directional combat, tactical timing, and truthful attacks without continuously chasing a moving target.

**Existing Decisions Affected:** Extends *Expressive Adventure Combat Philosophy* (2026-11-27; Gameplay Foundation §9), which is unchanged. Preserves P007 evidence; P007's attack timings and start-of-attack direction snapshot remain Prototype Assumptions.

**Questions Still Open:** Correction and commitment windows, recovery, hit geometry, buffering, cancellation, and weapon differences.

**Development Note:** The five entries dated 2026-12-02 are an editorial grouping of high-level approvals from the Combat Controls & Interaction Model investigation. They extend, and do not replace, the 2026-11-27 philosophy. They do not approve any targeting model, aiming algorithm, dodge rule, timing, movement value, stagger/interruption rule, weapon mechanic, input binding, or First Integrated Playable scope. Preferred candidates, Strong Recommendations, and Experimental Ideas are in `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` (§7 for this entry; §13.2 for remaining status boundaries).

---

## 2026-12-02 — Fluid Movement & Weighted Strikes

**Category:** Combat / Movement & Attack Commitment

**Decision:** Preserve substantial player-driven movement during ordinary melee attacks, with responsive startup, limited movement commitment during the active strike, and smooth restoration of mobility in recovery.

**Status:** Approved Direction — high-level only. Approved by Quon during the Combat Controls & Interaction Model investigation; recorded in this consolidated entry on 2026-12-02. Not implementation authorization.

**Reasoning:** Balances mobility, physical impact, and tactical positioning without making ordinary attacks feel rooted or unresponsive.

**Existing Decisions Affected:** Builds on *Expressive Adventure Combat Philosophy* (2026-11-27) and *Responsive Attack Startup & Directional Commitment* (2026-12-02). Does not reintroduce automatic ordinary-gold movement penalties.

**Questions Still Open:** Movement scaling, phase durations, acceleration, authored momentum, cancellation, and weapon-specific behavior.

**Not approved by this entry:** Speed multipliers (the 60–80% active-strike range in the working reference is illustrative only), movement code, root motion, or attack propulsion. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §8.

---

## 2026-12-02 — Skill-Based Combat Depth

**Category:** Combat / Skill & Mastery

**Decision:** Reward spacing, timing, positioning, enemy knowledge, and tactical decision-making. Keep combat approachable without making indiscriminate repeated attacks consistently optimal; players should improve through mastery rather than rely only on equipment strength.

**Status:** Approved Direction — high-level only. Approved by Quon during the Combat Controls & Interaction Model investigation; recorded in this consolidated entry on 2026-12-02. Not implementation authorization.

**Reasoning:** Supports sustained engagement and meaningful player learning without fighting-game complexity or constant high difficulty.

**Existing Decisions Affected:** Extends *Expressive Adventure Combat Philosophy* (2026-11-27). Preserves weapon diversity, wealth-driven power (*Gold Power With Wealth-Driven External Danger*, 2026-11-14), and intrinsic combat enjoyment.

**Questions Still Open:** Exact mechanical expressions, difficulty progression, balance, enemy variety, and evaluation thresholds.

**Not approved by this entry:** Recommendations to defer stamina, blocking, parrying, perfect-dodge rewards, and complex combo systems are Strong Recommendations, not formal Deferred or Rejected decisions. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §4.

---

## 2026-12-02 — Balanced Offensive & Defensive Combat

**Category:** Combat / Offensive & Defensive Interaction

**Decision:** Pursue both readable defensive reactions followed by opportunities to punish and skillful offensive pressure, including appropriate interruption opportunities. Use dodge-and-punish as the preferred starting interaction for investigation, not the only intended combat rhythm.

**Status:** Approved Direction — high-level only. Approved by Quon during the Combat Controls & Interaction Model investigation; recorded in this consolidated entry on 2026-12-02. Not implementation authorization.

**Reasoning:** Makes aggression and defensive timing meaningful while avoiding shallow attack spam and exclusively passive wait-and-counter combat.

**Existing Decisions Affected:** Builds on *Expressive Adventure Combat Philosophy* (2026-11-27), *Skill-Based Combat Depth* (2026-12-02), and *Fluid Movement & Weighted Strikes* (2026-12-02).

**Questions Still Open:** Stagger and interruption rules, vulnerabilities, enemy responses, defensive windows, aggression balance, and multi-enemy behavior.

**Not approved by this entry:** A stagger mechanic, poise meter, universal interruption rule, or specific enemy AI. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §§4 and 10.

---

## 2026-12-02 — Responsive Tactical Evasion

**Category:** Combat / Defensive Philosophy

**Decision:** Pursue responsive, dependable, player-directed evasion that rewards positioning and timing, prioritizes evasion intent over attack orientation, and does not become an unlimited universal escape.

**Status:** Approved Direction — high-level only. Approved by Quon during the Combat Controls & Interaction Model investigation; recorded in this consolidated entry on 2026-12-02. Quon's agreement with the 2026-12-02 recommendations is interpreted narrowly as approval of the defensive philosophy, not of any specific candidate rule. Not implementation authorization.

**Reasoning:** Complements weighted strikes and skillful offense while preserving trustworthy movement/defense and meaningful tactical decisions.

**Existing Decisions Affected:** Extends *Expressive Adventure Combat Philosophy* (2026-11-27) and *Balanced Offensive & Defensive Combat* (2026-12-02). Informed by P007 without promoting its dodge implementation; P007's dodge values remain Prototype Assumptions.

**Questions Still Open:** Exact directional and neutral-input behavior, physical vs. hybrid evasion, invulnerability, cooldown/recovery, distance, collision, steering, cancellation, buffering, and repeated-dodge balance.

**Not approved by this entry:** Hybrid evasion with a brief protection window (leading experimental candidate) and the directional/neutral dodge rules remain Experimental. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §9.

**Status clarification (2026-12-03):** The high-level physical-versus-hybrid choice is now settled by *Balanced Hybrid Tactical Evasion* (2026-12-03 entry). Protection timing, directional and neutral-input dodge rules, distance, collision, recovery, cancellation, buffering, and repeated-evasion balance remain open, and P007's dodge values remain Prototype Assumptions.

---

## 2026-12-03 — Balanced Hybrid Tactical Evasion

**Category:** Combat / Defensive Mechanics & Interaction Model

**Decision:** Pursue meaningful physical displacement with a brief damage-protection interval. Both leaving a threat's hit area and correctly timed protection during overlap are legitimate defensive strategies. Successful evasion should support tactical repositioning and offensive follow-up. Begin mechanical exploration with a simple dodge-centered foundation rather than requiring additional defensive resources.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; the hybrid evasion discussion took place on 2026-12-02 and is recorded in this consolidated entry on 2026-12-03. Individual approval timestamps are not independently established, and no separate approval by Jason is inferred. Not implementation authorization.

**Reasoning:** Supports fluid, aggressive adventure combat while preserving timing, spacing, and player agency.

**Existing Decisions Affected:** Builds on *Responsive Tactical Evasion*, *Balanced Offensive & Defensive Combat*, and *Fluid Movement & Weighted Strikes* (all 2026-12-02), which are unchanged. Settles the high-level physical-versus-hybrid evasion choice that those entries and Gameplay Foundation §9 left open. Does not validate P007's dodge implementation; P007's dodge values remain Prototype Assumptions.

**Questions Still Open:** Protection timing, movement, collision, neutral-input fallback, recovery, repeated evasion, special threat exceptions, cancellation, and buffering.

**Not approved by this entry:** Any dodge distance, protection window, steering, cooldown, animation, or directional/neutral dodge rule. Starting without stamina, blocking, or parrying is a recommended initial scope, not a permanent rejection or formal Deferred decision.

**Development Note:** The seven entries dated 2026-12-03 are an editorial grouping of high-level approvals from the Combat Controls & Interaction Model investigation, consolidated after the 2026-12-02 entries. They extend, and do not replace, *Expressive Adventure Combat Philosophy* (2026-11-27) and the five 2026-12-02 entries. They do not approve any targeting or aim-assistance algorithm, hit-processing rule, dodge rule, timing or tuning value, enemy coordination, input binding, action-priority rule, prototype identifier, or First Integrated Playable scope. Leading candidate mechanics and the recommended evaluation approach are in `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` (§9 for this entry; §13 for the decision register and remaining status boundaries).

---

## 2026-12-03 — Seamless Free Combat & Optional Opponent Focus

**Category:** Combat / Target Interaction

**Decision:** Free-directional combat is the foundation. Deliberate optional opponent focus supports committed confrontations without restricting movement freedom, directional evasion, or responses to other threats.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; recorded in this consolidated entry on 2026-12-03. Not implementation authorization.

**Reasoning:** Allows natural transitions between exploration, duels, and group encounters.

**Existing Decisions Affected:** Builds on *Expressive Adventure Combat Philosophy* (2026-11-27) and *Responsive Tactical Evasion* (2026-12-02). Advances the previously preferred free-directional/optional-focus direction (Combat Interaction working reference §5) to a high-level Approved Direction. P007's opponent-focus result remains promising single-developer evidence; its focus implementation, controls, and acquisition/release ranges are not validated and remain Prototype Assumptions.

**Questions Still Open:** Acquisition, switching, release, input gestures, manual override, facing transitions, occlusion, and UI.

**Not approved by this entry:** Any targeting implementation, lock-on model, selection algorithm, or targeting UI. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §5.

---

## 2026-12-03 — Player Intention & Spatially Honest Attacks

**Category:** Combat / Aiming & Hit Geometry

**Decision:** Deliberate player intention takes precedence over automatic targeting. Assistance should improve control rather than override intent. Attacks can affect multiple opponents when actual attack geometry permits, independently of opponent focus.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; recorded in this consolidated entry on 2026-12-03. Not implementation authorization.

**Reasoning:** Prevents surprising redirection and supports meaningful weapon reach, coverage, and tactical differentiation.

**Existing Decisions Affected:** Builds on *Responsive Attack Startup & Directional Commitment* (2026-12-02), *Seamless Free Combat & Optional Opponent Focus* (2026-12-03), and *Expressive Adventure Combat Philosophy* (2026-11-27). Advances the aiming and attack-geometry principles in the Combat Interaction working reference §§6–7; does not approve specific hit processing.

**Questions Still Open:** Aim activation, candidate scoring, correction limits, direction fallback, attack geometry, target eligibility, per-swing hit counts, and obstruction.

**Not approved by this entry:** Any aim-assistance algorithm, aim precedence rule, hit-processing method, or damage rule. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §§6–7.

---

## 2026-12-03 — Readable Multi-Enemy Combat Pressure

**Category:** Combat / Encounter Design

**Decision:** Group encounters reward awareness, positioning, timing, intelligent offense, and defense. Preserve active, believable enemy behavior while avoiding excessive or unreadable simultaneous pressure.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; recorded in this consolidated entry on 2026-12-03. Not implementation authorization.

**Reasoning:** Supports fair tactical group combat rather than unavoidable attacks or artificial strict turns.

**Existing Decisions Affected:** Builds on *Skill-Based Combat Depth* and *Balanced Offensive & Defensive Combat* (both 2026-12-02) and *Glimmer Creature and Waystation Encounter Direction* (2026-11-27), which is unchanged.

**Questions Still Open:** Spacing, timing, coordination, threat overlap, disengagement, offscreen warnings, and difficulty.

**Not approved by this entry:** A group coordinator, attack-token framework, or exact creature behavior. Glimmer behaviors discussed as illustrations remain Experimental. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §10.2.

---

## 2026-12-03 — Intuitive Combat with Optional Precision

**Category:** Combat / Input Interaction

**Decision:** Ordinary combat remains approachable without continuous manual aiming. Deliberate directional aiming provides immediate additional control when desired.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; recorded in this consolidated entry on 2026-12-03. Not implementation authorization.

**Reasoning:** Combines low input burden with intentional mastery.

**Existing Decisions Affected:** Builds on *Seamless Free Combat & Optional Opponent Focus* and *Player Intention & Spatially Honest Attacks* (both 2026-12-03) and *Expressive Adventure Combat Philosophy* (2026-11-27).

**Questions Still Open:** Contextual assistance algorithm, mouse aim semantics, stick deadzones, explicit aim activation, and fallback.

**Not approved by this entry:** Any aim-assistance algorithm or input binding. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §6.

---

## 2026-12-03 — Input Method Parity & Ergonomics

**Category:** Combat / Accessibility & Controls

**Decision:** Keyboard/mouse and controller support equivalent gameplay capabilities through appropriate, comfortable inputs. Simultaneous movement, aiming, attacking, and evasion inform control design.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; recorded in this consolidated entry on 2026-12-03. Not implementation authorization.

**Reasoning:** Avoids device-dependent tactical restrictions and unnecessary physical input burden.

**Existing Decisions Affected:** Builds on the "control before complexity" principle of *Expressive Adventure Combat Philosophy* (2026-11-27) and *Intuitive Combat with Optional Precision* (2026-12-03).

**Questions Still Open:** Bindings, remapping, focus gestures, physical-device testing, input comfort, and held inputs.

**Not approved by this entry:** Any keyboard/mouse or controller mapping. Candidate mappings are provisional. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §6.2.

---

## 2026-12-03 — Predictable Action Priority

**Category:** Combat / Input Arbitration & Commitment

**Decision:** Resolve overlapping inputs according to player intention, defensive responsiveness, and meaningful action commitment. Cancellation and buffering should support deliberate actions without unwanted queued sequences.

**Status:** Approved Direction — high-level only. Approved by Quon in the Creative Director / First Integrated Playable conversation; recorded in this consolidated entry on 2026-12-03. Not implementation authorization.

**Reasoning:** Preserves dependable controls without eliminating the consequences of attack timing.

**Existing Decisions Affected:** Builds on *Responsive Attack Startup & Directional Commitment* and *Responsive Tactical Evasion* (both 2026-12-02) and *Balanced Hybrid Tactical Evasion* (2026-12-03).

**Questions Still Open:** Exact priorities, phase boundaries, buffer length and expiry, held inputs, cancellation, attack follow-up, and interaction conflicts.

**Not approved by this entry:** Any priority rule, cancellation window, or buffer value. See `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md` §7.2.

---

## 2026-12-03 — Presentation-First Combat Evaluation

**Category:** Production Priority / Combat Evaluation / Temporary Assets

**Decision:** Pursue a bounded Minimum Evaluable Presentation investigation using the existing P007 gameplay baseline before introducing substantial new combat mechanics. Prioritize free temporary character assets, truthful animation and combat feedback, and controlled human evaluation.

**Status:** Approved Direction — approved by Quon on 2026-12-03.

**Reasoning:** P007's presentation limitations reduced confidence in its combat findings. A controlled presentation comparison can help distinguish presentation problems from mechanical and control problems without requiring final artwork or a permanent pipeline.

**Existing Decisions Affected:** Extends *Transition to a First Integrated Playable Experience* (2026-11-17) toward First Integrated Playable planning and supports *Expressive Adventure Combat Philosophy* (2026-11-27) and its twelve supporting combat directions (2026-12-02 and 2026-12-03). Historical prototype findings remain unchanged.

**Questions Still Open:** Actual asset suitability, collaborator licensing, integration effort, presentation effectiveness, and subsequent playable development scope.

**Authorization boundary:** E1-A1 asset suitability, permitted free asset acquisition, inspection, and bounded technical compatibility testing are authorized (approved asset expenditure: $0). Full E1 integration requires subsequent approval.

*Status update (2026-12-03):* E1-A1 closed; findings in `working/GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md`. Quon approved **E1-A2 presentation integration** (2026-12-03) with the recommended temporary kit: RGS_Dev Animated 2D Top Down Character (player; local-only, not committed) and Cole Foster stag beetle (enemy; CC0). Scope is that report's §23: a separate test scene with read-only visual adapters over the unchanged P007 gameplay, a placeholder/stock toggle, local-asset fallback, and an adapter-isolation check. No gameplay, timing, geometry, collision, camera or tuning change; no permanent animation pipeline; no prototype identifier.

**Not approved by this entry:** Combat-first checkpoints B–D, any candidate combat mechanic, complete E1 integration, selection of any asset pack, an animation architecture or permanent pipeline, a prototype identifier (including P008), or First Integrated Playable implementation.

*Status update (2026-12-04):* E1-A2 was implemented and accepted, and the separately proposed E1-A3 controlled comparison was omitted. See *Minimum Evaluable Presentation Acceptance & Working Baseline* (2026-12-04).

---

## 2026-12-04 — Minimum Evaluable Presentation Acceptance & Working Baseline

**Category:** Production Priority / Prototype Evaluation

**Decision:** Accept E1-A2 as a sufficient Minimum Evaluable Presentation for subsequent combat development. Adopt the improved temporary presentation as the primary working baseline, and retain the original placeholder presentation as a fallback and diagnostic reference. Omit the separately proposed E1-A3 controlled presentation comparison.

**Status:** Approved Direction — approved by Quon on 2026-12-04.

**Reasoning:** Technical validation, static rendering evidence and qualitative human visual inspection provide sufficient evidence for the immediate development decision. Additional controlled presentation testing is unlikely to materially change the next development priority.

**Existing Decisions Affected:**
- Refines *Presentation-First Combat Evaluation* (2026-12-03): its "controlled human evaluation" is satisfied for this purpose by the qualitative inspection, not by a controlled comparison.
- Refines the recommended evaluation sequence in the Combat Interaction working reference (§12.4, checkpoint A).
- Preserves *Transition to a First Integrated Playable Experience* (2026-11-17) and all previously approved combat directions.

**Evidence:** `working/GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md`, covering:
- A1 asset and licensing findings;
- the A2 implementation and gameplay-isolation check;
- automated validation;
- the loading correction;
- Quon's 2026-12-04 visual inspection: five Good, four Acceptable, no blocking issues reported.

The inspection was a single-developer qualitative check, not a controlled A/B test.

**Questions Still Open:** Quantitative presentation benefits, broader player preferences, animation quality, final asset production, licensing, and specific combat mechanics.

**Not approved by this entry:**
- Validation of P007's combat mechanics.
- Final status for any temporary asset.
- Checkpoint B (Core Combat Refinement) scope or implementation, or checkpoints C–D.
- Any candidate combat mechanic, including the backstep preference recorded in the inspection.
- A permanent animation pipeline.
- A prototype identifier (including P008).
- First Integrated Playable implementation.

*Status update (2026-12-04):* Quon later approved the Checkpoint B milestone scope and the B1 planning direction. See *Checkpoint B — Core Combat Refinement* and *B1 — Movement & Directional Control* below. Checkpoint B implementation and checkpoints C–D remain unapproved.

---

## 2026-12-04 — Checkpoint B — Core Combat Refinement

**Category:** Development Milestone / Combat Refinement

**Decision:** Establish Checkpoint B as a bounded, coherent single-opponent combat refinement milestone on the accepted E1 presentation baseline. Investigate movement, aiming, opponent focus, attack commitment, tactical evasion and enemy interaction through manageable playable increments:

- B1 — Movement & Directional Control
- B2 — Aiming & Opponent Focus
- B3 — Attack Lifecycle & Weight
- B4 — Tactical Evasion
- B5 — Enemy Interaction & Combat Rhythm
- B6 — Integrated Duel Evaluation

These are increments within one milestone, not six independently numbered prototypes.

**Status:** Approved Direction — approved by Quon on 2026-12-04.

**Reasoning:** E1 provides enough presentation to evaluate combat. P007 findings and the established combat philosophy justify direct gameplay refinement. Developing interconnected mechanics in a shared playable environment supports faster iteration and meaningful human evaluation.

**Existing Decisions Affected:**
- Builds on *Expressive Adventure Combat Philosophy* (2026-11-27) and the twelve combat interaction directions (2026-12-02 and 2026-12-03), which are unchanged.
- Follows *Minimum Evaluable Presentation Acceptance & Working Baseline* (2026-12-04), which named Checkpoint B as the next planning priority.
- Adopts checkpoint B of the combat-first sequence in the Combat Interaction working reference §12.4 as an approved milestone. Checkpoints C–D remain Strong Recommendations.
- Supports First Integrated Playable planning (*Transition to a First Integrated Playable Experience*, 2026-11-17). Does not authorize First Integrated Playable implementation.

**Questions Still Open:** Specific mechanics, controls, tuning, architecture, animation solutions and final acceptance criteria.

**Not approved by this entry:** Implementation of any increment or candidate mechanic; each needs its own specification and approval. Also not approved: checkpoints C–D, multiple enemies, a prototype identifier (including P008), a permanent combat or animation framework, or First Integrated Playable implementation.

**Status update (2026-12-21):** See [Checkpoint B Development Passes](#2026-12-21--checkpoint-b-development-passes) for the current pass-level planning and authorization structure.

---

## 2026-12-04 — B1 — Movement & Directional Control

**Category:** Combat Refinement / Movement & Directional Control

**Decision:** Preserve continuous analog movement, investigate movement responsiveness, separate gameplay direction from displayed sprite direction, and improve visual directional stability while preserving existing combat functionality.

**Status:** Approved Direction — approved by Quon on 2026-12-04. Technical planning authorized; runtime implementation pending review.

**Reasoning:** E1 human inspection reported abrupt movement, discrete visual direction transitions and foot sliding. Repository inspection confirmed continuous analog travel, highly responsive movement tuning (5.0 m/s, 80 m/s² acceleration, 120 m/s² deceleration) and eight-direction gameplay facing.

**Existing Decisions Affected:**
- First increment of *Checkpoint B — Core Combat Refinement* (2026-12-04).
- Consistent with *Fluid Movement & Weighted Strikes* (2026-12-02) and *Input Method Parity & Ergonomics* (2026-12-03).
- P001 and P007 movement and facing values remain Prototype Assumptions, and the P007 and E1 scenes remain historical fixtures.

**Questions Still Open:** Final tuning, hysteresis, animation cadence, architecture, and precise attack-direction behavior.

**Not approved by this entry:**
- The proposed specification and technical plan (`features/checkpoint_b1_movement_directional_control.md`), including its candidate profiles (Balanced 45/90, Weighted 30/70), the 8° hysteresis tolerance, the facilitator key and any reversal-braking change.
- Any change to attack geometry, dodge direction or attack commitment.
- Any B2–B6 work.

*Status update (2026-12-05):* The Creative Director accepted the B1 specification and thin-extension plan with amendments, and Quon's handoff authorized **bounded B1 implementation and validation** (record: the feature specification's Approval Record). The candidate profiles (Existing 80/120, Balanced 45/90, Weighted 30/70) and the 8° tolerance are authorized **for comparison testing only**. They are not final tuning. Reversal braking, any change to attack, dodge, focus, damage or enemy rules, and B2–B6 remain unauthorized.

*Status update (2026-12-06):* B1 was implemented, evaluated and accepted as the working baseline, with Existing tuning as the default. See *B1 — Movement & Directional Control Acceptance and Working Baseline* (2026-12-06).

---

## 2026-12-05 — Visual Feedback Capability Spike Closeout

**Category:** Development Tooling / AI-Assisted Workflow

**Decision:** Accept the Visual Feedback Capability Spike as a successful bounded technical investigation. Keep its native Godot visual-diagnostics method as a research reference, and preserve its evidence. Permanent tooling adoption is deferred.

**Status:** Approved Direction — approved by Quon on 2026-12-05. Permanent tooling adoption: Deferred.

**Reasoning:** In an isolated `git archive` workspace of `a443e3c`, using the unchanged P007 scene, the spike achieved:
- six successful scripted executions
- six synchronized screenshot and runtime-state captures
- six correct comparative visual diagnoses (3 defects, 3 clean)
- zero human interventions
- P007 regression 266/266
- no changes to protected repository files

The diagnoses were comparative: the evaluator used the paired conditions. All six attacks missed, so gameplay equivalence covers non-contact swings only. Full record: `working/GOLDKING_VISUAL_FEEDBACK_SPIKE_WORKING_v0.1.md`. Evidence: `research/visual_feedback_spike_2026-12-05/`.

**Existing Decisions Affected:** None.

**Questions Still Open:**
- Independent visual judgment.
- Subtle defect detection.
- Equivalence in scenarios where attacks hit.
- Autonomous correction.
- Cross-platform reliability.
- AI costs.
- Measured development productivity improvements.

**Not approved by this entry:**
- Adopting the temporary runner, or any permanent diagnostic tooling.
- Changing the development workflow.
- Installing an MCP integration or any dependency.
- Further visual-tooling experiments. These remain unapproved research candidates:
  - closed-loop visual correction (preferably when a relevant development task naturally arises)
  - independent visual defect evaluation
  - automated animation verification
  - productivity comparisons
  - broader editor and runtime integration
  - Godot MCP evaluation

---

## 2026-12-06 — B1 — Movement & Directional Control Acceptance and Working Baseline

**Category:** Combat Refinement / Movement & Directional Control

**Decision:** Accept B1 as the working foundation for subsequent combat refinement. Retain:
- Existing movement tuning as the default (5 m/s, 80 m/s² acceleration, 120 m/s² deceleration);
- Balanced and Weighted as optional development comparisons (F9);
- the directional separation (continuous gameplay facing, snapped compatibility facing for existing combat rules, independent displayed facing);
- accumulated walk-cycle playback;
- the provisional 8° visual hysteresis.

The current B1 movement investigation is concluded.

**Status:** Approved Direction — working baseline, 2026-12-06 (Creative Director decision relayed by Quon's handoff).

**Reasoning:** B1's technical validation passed. Existing movement received positive keyboard feedback, and the later comparison found no noticeable improvement from the alternative profiles. More movement tuning is unlikely to change the immediate development decision.

**Evidence:**
- Human findings: feature specification §13 and Prototype Log, *Checkpoint B1 evidence*.
- Session 1 (2026-12-05): Jason, Existing profile, keyboard, Good on all nine rated areas.
- Later report: "the movement felt the same across different modes". The tester, device, procedure and attempt counts for that comparison were not recorded.
- Automated validation: B1 70/70.

**Existing Decisions Affected:**
- Closes the implementation authorized under *B1 — Movement & Directional Control* (2026-12-04; status update 2026-12-05).
- Advances *Checkpoint B — Core Combat Refinement* (2026-12-04) to B2.
- Builds on *Minimum Evaluable Presentation Acceptance & Working Baseline* (2026-12-04): the working scene for combat refinement is now `game/prototypes/checkpoint_b/combat_refinement.tscn`. The P007 and E1 scenes remain unchanged historical fixtures.

**Questions Still Open:**
- Physical controller evaluation.
- Final movement tuning.
- Final locomotion animation and stride cadence.
- Direction-relative movement speeds.
- Sprite and combat direction alignment.
- Eventual combat-facing precision.
- Reversal-specific braking, if future evidence warrants it.

**Not approved by this entry:**
- Production validation of GoldKing's movement or combat system.
- Final movement tuning, or a finding that the three profiles are objectively equivalent.
- The playtest-raised candidates (direction-relative locomotion, context-sensitive evasion). These are Experimental Ideas in the Combat Interaction working reference §13.5.
- B2 scope, candidate mechanics or implementation; B3–B6; checkpoints C–D; P008; First Integrated Playable implementation.

---

## 2026-12-09 — GitHub-First Documentation & Knowledge Management

**Category:** Development Workflow / Knowledge Management

**Decision:** Adopt a GitHub-first documentation workflow for GoldKing.

- The `main` branch is the authoritative location for committed project documentation, subject to the existing source hierarchy.
- ChatGPT project conversations retrieve relevant documentation directly from GitHub when current project knowledge is required.
- Routine manual synchronization of committed documentation into ChatGPT Project Sources is discontinued.
- Uploaded Project Sources may serve as fallback snapshots but must not override current authoritative repository documents. Disclose unavailable GitHub access before relying on potentially outdated snapshots.
- Formal source reviews and development handoffs identify the repository commit consulted.
- Existing source hierarchy, human approval requirements, documentation validation and Git change-management procedures remain unchanged.

**Status:** Approved Direction — approved by Quon, 2026-12-09.

**Reasoning:** Three successful read-only integration tests demonstrated persistent GitHub connectivity, independent retrieval across project conversations, commit-pinned document retrieval, detection of missing or stale uploaded documents, and retrieval of revised and newly created documents after a merge. Routine duplicate uploads introduce unnecessary administrative effort and synchronization risk.

**Verification Evidence:**
- Test 1 — initial GitHub integration proof of concept (2026-12-04), at `a443e3ce346a1e8a7ebc67d13e2bd18e95e9e121`.
- Test 2 — independent repository retrieval from a separate GoldKing ChatGPT project conversation (2026-12-04), also at `a443e3c`. Tests 1 and 2 used the same commit but verified different capabilities.
- Test 3 — post-merge freshness verification (2026-12-09), at `32607dfa02c53f1f7d9025eea58a5861256e6938`: 10/10 reported integration checks passed. This verifies retrieval, not gameplay or exhaustive document equality.
- Detailed test records reside in GoldKing ChatGPT project conversations outside the repository.

**Existing Decisions Affected:**
- Routine manual Project Sources synchronization is superseded.
- Existing documentation authority and repository approval procedures are preserved.
- No changes to narrative canon, gameplay direction, prototype conclusions, milestone or implementation authorization.

**Questions Still Open:**
- Direct branch-based documentation submission from ChatGPT as a standing workflow.
- Agent-assisted documentation review and coordination.
- Long-term retention of redundant uploaded snapshots.

**Deferred:**
- Jason's integration onboarding until his music and sound responsibilities begin.
- Custom synchronization infrastructure unless a demonstrated need arises.

**Approval Boundary:** This decision approves GitHub-first retrieval and discontinuation of routine manual synchronization. It does not establish standing authorization for autonomous repository writes, direct changes to `main`, automated merges or additional agent infrastructure. Quon separately authorized Investigation 005 as a bounded exception to prepare this documentation-only closeout on an isolated branch, commit and push only the two specified files, and open a draft pull request for review. Merge requires separate approval. This experiment does not approve a permanent submission workflow.

---

## 2026-12-15 — Minimum Viable Security & Agent Autonomy (Investigations 006C/006D)

**Category:** Development Workflow / Agent Security

**Decision:** Adopt a practical, bounded agent-autonomy configuration for GoldKing and return to gameplay development. Investigations 006C and 006D are combined into this single implementation pass. The goal is sufficient practical security, not exhaustive security qualification.

- **Repository:** remains public.
- **GitHub access for agents:** the official hosted GitHub MCP server, configured per machine and never committed.
  - Exposed tools are restricted to repository, issue and pull request reads plus issue comments.
  - Lockdown mode is enabled.
  - Write, merge, branch, file and workflow tools are excluded both server-side and by Claude Code deny rules.
- **MCP credential:** a fine-grained personal access token limited to this repository.
  - Permissions: Metadata read, Contents read, Issues read/write, Pull requests read; 90-day expiry.
  - Stored in the operating system's credential store and supplied by a header helper, not written into configuration.
  - Git publishing authority stays separate from this credential.
- **Repository protection:** an active GitHub branch ruleset (`GoldKing Main Protection`) on `main` blocks force pushes and branch deletion, with no bypass list.
  - No required reviews, status checks, linear history or mandatory pull requests, so the approved local `--no-ff` merge, milestone tag and branch cleanup procedures are unchanged.
- **Claude Code:**
  - Auto mode is activated per session (`claude --permission-mode auto` or Shift+Tab). It is not set globally, and project-level `defaultMode` stays `default`.
  - `bypassPermissions` is never used.
  - Native Bash sandboxing is enabled in local settings: fail closed, no unsandboxed fallback, network limited to GitHub hosts, and writes limited to the project and Godot's per-project data folder.
  - Existing deny rules for sensitive files, credentials and destructive Git and filesystem operations are retained.
- **Committed permissions:** `git add`, `git commit` and `git switch` are no longer forced to prompt. They are governed by Auto mode and assignment-level authorization. `git checkout`, `git restore`, `git push` and Godot invocations still prompt; merges and force operations remain restricted.
- **Approval model:** assignment-level authorization, as documented in `AGENTS.md` (*Assignment-Level Authorization*).

**Status:** Approved Direction — approved by Quon, 2026-12-15. Local configuration has been established and verified as recorded below. Permanent operational adoption is subject to Quon's final review of this pass.

**Reasoning:** Investigation 006B Phase A (Issue #3) showed that native sandboxing is compatible with GoldKing's Git inspection and all eight Godot validation commands. Its one blocker was that sandboxed GitHub CLI cannot read its configuration. A scoped MCP credential removes the need for agent GitHub CLI access and keeps broader personal credentials out of routine agent work, without custom infrastructure. Per-action conversational approvals for routine local work added cost without meaningful protection.

**Verification Evidence (2026-12-15, Claude Code 2.1.348, local):**
- **GitHub MCP:**
  - Connected with the fine-grained token supplied by the header helper.
  - Retrieved the authenticated identity, Issue #3, and `CLAUDE.md` from `main` at `b819f75`.
- **Effective tool inventory:** exactly the nine intended tools — eight reads plus `add_issue_comment`. No write, merge, branch, file or workflow tools were exposed.
- **Credential scope:** repository selection and permissions were configured by Quon in GitHub as instructed. Claude did not read the token, and no tool exposes its grants.
- **Ruleset:** GitHub reports exactly two active rules on `main`, `deletion` and `non_fast_forward`, from one repository ruleset. The ruleset name and empty bypass list were configured by Quon as instructed; this API does not show them.
- **Auto mode:** active in the session. Native sandbox: active, with GitHub CLI unavailable inside it as expected.
- **Godot:** the P007 regression ran sandboxed, 266 passed / 0 failed, exit 0. The only error was the known certificate warning.
- **Safeguards:** existing deny rules were retained and the original local rules confirmed intact. No credentials, local paths or art appear in tracked changes. `game/` and `tests/` are unchanged from `b819f75`.
- **Not verified:** whether sandboxed Git can reach the keychain Git credential (push remains human-run). The other seven Godot commands were not re-run; Phase A covered them.

**Accepted Phase A findings (Issue #3):**
- Accepted as a completed compatibility experiment, not as security qualification.
- Known limitations remain documented:
  - A Godot macOS system certificate warning inside the sandbox; harmless for offline work.
  - Process substitution is unavailable inside the sandbox.
  - Licensed-art checks are skipped when the art is absent.
  - Pre-existing shutdown warnings.
  - Unconfirmed prompt behaviour for denied network hosts.
  - Unconfirmed Git hooks/config write protection.

**Accepted residual risks:**
- Keychain storage and Bash deny rules reduce, but do not eliminate, credential exposure. A broad personal GitHub CLI login and the Git HTTPS credential helper remain on the development machine. They are not revoked or changed. Push remains human-approved, and force pushes are denied both locally and by the ruleset.
- MCP calls run outside the Bash sandbox. The fine-grained token's permissions are the underlying authority boundary.
- Fine-grained tokens can read any public repository.
- Lockdown mode is a best-effort prompt-injection filter, not an authorization boundary. Issue, pull request and file content remains data, never authorization.
- Auto mode's classifier and the sandbox are not complete security boundaries. This configuration is not suitable for arbitrary unattended or untrusted workloads.

**Deferred:**
- Remaining 006B Phase B and Phase C experiments.
- Dedicated agent VM/container or separate clone.
- Custom authentication proxies, GitHub Apps or credential masking.
- CI/CD.
- Formal approval-reduction benchmarks.
- Godot certificate-store remediation.
- Unrelated MCP integrations.

All of these can be revisited if a real development need arises.

**Existing Decisions Affected:** None of canon, gameplay direction, prototype conclusions or milestone authorization. GitHub-First Documentation (2026-12-09) is unchanged; MCP is now the agent's GitHub retrieval path.

**Approval Boundary:** Pushing, merging into `main`, scope changes, new dependencies or integrations, security configuration and credential changes, destructive operations, publishing builds or licensed art, and promoting experimental gameplay decisions all still require separate explicit human approval. Human playtesting and creative approval remain mandatory.

**Next priorities (as of 2026-12-15):** Investigation 004 (workflow), then B2 — Aiming & Opponent Focus planning (gameplay). No gameplay implementation is authorized by this entry.

**Status update (2026-12-20):** Quon approved permanent operational adoption of the consolidated 006C/006D configuration. [Issue #3](https://github.com/quonkelley/gold-king/issues/3) was closed as completed. The [final acceptance comment](https://github.com/quonkelley/gold-king/issues/3#issuecomment-7892325118) records independent review of [merge commit `68d3b58c508014f643541f2a51dde80ff2eb8270`](https://github.com/quonkelley/gold-king/commit/68d3b58c508014f643541f2a51dde80ff2eb8270) and main protection, and acceptance of the reported verification results with the residual risks and deferrals above. Local credential grants, sandboxed Git credential access and the issue-comment prompt remained outside independent verification.

---

## 2026-12-21 — Accelerated Development Workflow (Investigation 004)

**Category:** Development Workflow

**Status:** Approved Direction — approved by Quon.

**Decision:** Organize work around coherent playable improvements, broader feature briefs, bounded autonomous implementation and consolidated human checkpoints. The five stages are Creative Design & Feature Brief, Technical Planning & Implementation Authorization, Autonomous Development, Human Playtesting & Creative Review, and Acceptance & Integration. See the [Development Workflow](GOLDKING_DEVELOPMENT_WORKFLOW.md).

**Reasoning:** Reduce repeated planning cycles, handoffs and routine permission interruptions while preserving technical validation and human creative authority. Evaluate the outcome through actual development.

**Existing Decisions Affected:** Investigation 005 collaboration between ChatGPT and Claude Code is operational through GitHub documentation, issues and MCP. Use these capabilities where they reduce manual transfers. The December 9 GitHub-first decision and December 15 assignment-level authorization continue to apply.

**Approval Boundary:** Workflow adoption grants no gameplay implementation authority.

---

## 2026-12-21 — Checkpoint B Development Passes

**Category:** Development Milestone / Combat Refinement

**Status:** Approved Direction — approved by Quon.

**Decision:** Group the remaining Checkpoint B increments into two development passes with internal validation checkpoints and consolidated playable review.

- **Pass 01 — Player Combat Control & Expression:** B2 — Aiming & Opponent Focus, B3 — Attack Lifecycle & Weight, and B4 — Tactical Evasion.
- **Pass 02 — Enemy Interaction & Integrated Duel:** B5 — Enemy Interaction & Combat Rhythm and B6 — Integrated Duel Evaluation.

**Existing Decisions Affected:** The December 4 Checkpoint B milestone now uses pass-level briefs and bounded authorization in place of separate increment specifications and approvals as the default. The passes carry no P-series identifiers. The December 6 B1 acceptance and Existing tuning baseline, E1 presentation baseline and approved combat principles continue to apply.

**Status update (2026-12-21)** — See the subsequent Pass 01 direction and bounded authorization entries below.

**Questions Still Open:** Pass 01 creative direction and acceptance criteria, controls, mechanics, tuning and architecture. Physical-controller evaluation and final movement tuning remain open.

**Approval Boundary:** B2–B6 retain their original identifiers, design questions, learning objectives and validation requirements. Both passes are part of the single-opponent Checkpoint B milestone. Scope, candidate mechanics, tuning, architecture and gameplay implementation for B2–B6 require separate approval. Checkpoints C–D, multiple enemies, P008 and First Integrated Playable implementation remain unauthorized.

---

## 2026-12-21 — Checkpoint B Pass 01 — Player Combat Control & Expression

**Category** — Combat refinement

**Status** — Approved Direction, Quon, 2026-12-21. Creative direction and specified comparisons. See bounded implementation approval below.

**Decision** — Refine player control against one opponent on the accepted B1 and E1 foundations.

- **B2** adopts Natural Facing with Optional Precision. Explicit directional aim takes precedence over valid toggled focus, then current movement, then last meaningful facing. Override preserves selection. Valid focus resumes on release. Invalidation clears without automatic acquisition. Exclude contextual enemy orientation. Focus confers no movement or hit advantage. Keep continuous ground-plane attack direction independent of sprite sectors.
- **B3** uses responsive startup with limited correction, a committed active strike and recovery. Preserve player movement, briefly reduce it during active and restore it smoothly. Evasion can cancel startup and eligible recovery only. Favor evade on simultaneous ready requests. Use short expiring buffers, one attack per press, honest geometry and readable preparation, swing and impact. No automatic lunge.
- **B4** combines movement-directed, collision-respecting displacement with brief protection. Use one dedicated input, backward neutral travel relative to maintained facing, predictable recovery, short defensive buffering and one evade per press. No stamina, perfect-dodge rewards or automatic counterattacks.

**Evaluation** — Compare normal movement with reduced backward mobility under explicit aim or focus, approximately 60–80% active speed with full speed, subtle hit-stop with none, and simple with Jason’s contextual evasion. Explore approximately 80–120 ms buffering. These are experiments. Multiple-opponent switching and lateral quicksteps are deferred.

**Reasoning** — P007 exposed retreat-facing difficulty and a perceived benefit from focus. B1 supplies a movement reference. Evaluate ordinary control, optional precision and defensive timing together while isolating each comparison.

**Existing decisions affected** — Refines the December 2–3 combat directions and resolves the creative-direction question in *Checkpoint B Development Passes*. Retain the December 6 B1 decision, one-opponent scope and internal checkpoints. See [Pass 01 brief](features/checkpoint_b_pass01_player_combat_control_expression.md).

**Open** — Physical bindings, exact thresholds, timing, arbitration details, human acceptance and final tuning. Pass 02 mechanics, further checkpoints, P008 and integrated-playable implementation remain unauthorized.

---

## 2026-12-21 — Assignment-based engineering

**Approved Direction** — Quon approved Codex, Claude Code and Antigravity as assignable engineering agents under the shared [Development Workflow](GOLDKING_DEVELOPMENT_WORKFLOW.md). Quon and Jason retain creative authority. AGENTS.md governs shared practice. Agent-specific instructions and permissions remain local to their tools. This supports handoff without duplicating project rules or changing integrations, credentials or security boundaries.

---

## 2026-12-21 — Pass 01 bounded implementation authorization

**Approved Direction** — Quon approved the consolidated technical plan with five independent review amendments. Preserve legitimate pending inputs and prioritize eligible evasion. Capture buffered evasion intent on request. Show the effective sector and hittable point and test near misses. Validate ordinary combat before optional local hit-stop. Synchronize assignment-based engineering guidance.

Authorize Codex to consolidate documentation, create local branch `feature/checkpoint-b-pass01-player-combat`, implement and validate the [bounded pass](features/checkpoint_b_pass01_player_combat_control_expression.md) and refine locally. Preserve historical fixtures, global bindings and tests. Stop at the handoff for human play. No staging, commit, publication, push or merge. Comparisons and tuning remain provisional. Gameplay acceptance requires human review.

---

## 2026-12-22 — Checkpoint B Pass 02 — Enemy Interaction & Integrated Duel

**Approved Direction for investigation** — Quon approved B5 and B6 in one single-opponent, reward-free duel. Investigate contact recognition, enemy counterplay, rhythm, visible roll weight and voluntary replay. Use *GoldKing — The Science and Art of Satisfying Combat* as a working reference.

**Reasoning** — Quon found keyboard-only play more approachable, valued both held focus and manual precision, barely noticed the slower roll and could not perceive two stop ticks. Preserve B1 movement and the B2–B4 emphasis on accessible ordinary actions, optional precision, player control and viable offensive and defensive choices.

**Open** — Which cues clarify contact? Can a player distinguish damage from cancellation, discover early pressure and evade then punish? Can a roll look heavier without hiding control? Will players choose to repeat the encounter? Jason's independent report, Pass 01 integration, candidate selection, bindings and tuning remain open.

## 2026-12-22 — Pass 02 local engineering authorization

Quon approved the technical plan with five amendments. Communicate resistance during tracking, measure actual offensive opportunity, isolate six contact cues, trace follow-up responsiveness and compare three roll presentations. These authorize comparisons only.

Preserve Pass 01.1 in focused local documentation and playable checkpoints, branch from that tip and implement the [bounded duel](features/checkpoint_b_pass02_enemy_interaction_integrated_duel.md) with local validation. Leave Pass 02 unstaged and uncommitted. No push, merge, publication, issue updates or creative acceptance. Quon and Jason retain human evaluation and tuning decisions.

---

## 2026-12-22 — Checkpoint B acceptance • Pass 02.2

**Approved Direction — Quon.** After playing Pass 02.2, Quon reported that combat feels good and accepted the combined duel as GoldKing’s working single-opponent combat baseline. Use [the saved Pass 02 scene](../game/prototypes/checkpoint_b/pass02.tscn) for that reference. B1 remains the movement reference and Pass 01.1 remains a comparison.

**What changed.** This resolves candidate selection and supersedes the pending acceptance status above. Quon rejected 02.1 for insufficient challenge. The accepted revision retained the player controls, feedback, roll and lunge and changed enemy pressure. See [prototype evidence](GOLDKING_PROTOTYPE_LOG.md#checkpoint-b--pass-022-single-beetle-2026-12-22) and the [configuration record](features/checkpoint_b_pass02_enemy_interaction_integrated_duel.md).

**Limits.** Acceptance covers the playable experience. It grants no separate approval to individual experiments, numerical tuning, permanent bindings, art or production architecture. Jason’s independent assessment and cross-device findings remain unrecorded for this revision. Stage 5 covers closeout and integration review only. Integration, publication, further gameplay work and later checkpoints require separate authorization.

---

# Deferred Decisions

## 2026-11-11 — Procedural Generation

**Category:** Replayability / Level Generation

**Decision:**  
Do **not** commit GoldKing to procedural level generation yet.

Initial prototypes and early zones should be **hand-authored**.

**Status:** Deferred

**Reasoning:**  
The project needs to first discover what makes a good GoldKing environment.

Authored exploration currently better supports:

- Recognizable geography
- Secrets
- Environmental storytelling
- Mythology
- Easter eggs
- Meaningful landmarks
- World continuity

Procedural or systemic variation can be reconsidered later if repeated expeditions require additional variation.

**Possible Future Direction:**

> **Authored macro-world, variable micro-content.**

Possible variable elements could eventually include:

- Enemy groups
- Treasure placement
- Rare encounters
- Elite enemies
- Events
- Weather
- Temporary obstacles
- Small optional side locations

**Questions Still Open:**  
Whether GoldKing needs procedural generation at all.

---

# Prototype Assumptions

These ideas are important enough to test but are **not yet Approved Direction**.

## Gold Power vs. Burden

**Category:** Core Mechanic

**Status:** Prototype Assumption — **partly superseded (2026-11-14).** Kept as historical record.

**Status Note (2026-11-14):** P003 tested this assumption with automatic top-speed penalties and increased strike impact (see `GOLDKING_PROTOTYPE_LOG.md`, P003). After reviewing the results, Quon approved *Gold Power With Wealth-Driven External Danger* (Approved Decisions). Automatic physical burden from ordinary gold (reduced movement, dodge, recovery, or changed posture as a cost) is no longer the intended core downside. Gold-driven power is now part of that Approved Direction. Gold spilling when struck remains a Prototype Assumption for P004, and gold-seeking enemies fall under the new direction's open questions. The original text below is unchanged.

**Assumption:**  
Carrying more gold makes the Gold King increasingly powerful while simultaneously increasing physical burden and vulnerability.

Possible effects include:

- Increased damage
- Stronger gold abilities
- Reduced movement
- Reduced dodge effectiveness
- Longer recovery
- Changed posture
- Visible accumulation of wealth
- Gold spilling when struck
- Increased attention from gold-seeking enemies

**Prototype Question:**

> Can becoming richer feel increasingly powerful and increasingly dangerous at the same time without making the player want to avoid gold?

---

## Losing Unsecured Gold and Treasure

**Category:** Expedition Risk / Reward

**Status:** Prototype Assumption

**Assumption:**  
Gold and ordinary treasure collected during an expedition remain unsecured until successfully returned home.

Failing the expedition causes the current unsecured haul to be lost.

Previously secured wealth and permanent progression remain safe.

**Prototype Question:**

> Does losing the entire current haul create meaningful greed and extraction tension, or does it make failure feel excessively punishing?

**Questions Still Open:**

- Unique relic behavior
- Story-item behavior
- Recovery systems
- Voluntary retreat rules
- Mid-expedition banking
- Whether some upgrades can protect portions of the haul

---

## Midas-Inspired Gilding

**Category:** Combat / Powers / Exploration

**Status:** Open Question / Future Prototype

**Status Note (2026-12-01):** Quon approved *Foundational Midas Influence & Gold Powers* (Approved Decisions) as a high-level creative direction: the golden touch and gold-related powers should receive meaningful creative development, with an active, potentially combat, power as a preferred avenue for investigation. The specific abilities below, including gilding, and their source, acquisition, mechanics, and narrative role remain **Open**. The original text below is unchanged.

**Idea Under Consideration:**  
The Gold King may possess Midas-inspired supernatural abilities capable of gilding enemies, objects, or parts of the environment.

**Reason for Not Approving Yet:**  
The core movement, combat, collection, and gold-burden systems should be proven first.

---

# Rejected / Intentionally Avoided Directions

## Tile-Based World Navigation

**Status:** Rejected

GoldKing will not use a `For the King`-style tile or board map as its primary world-travel system.

---

## Traditional City-Builder Settlement Gameplay

**Status:** Rejected

GoldKing will not revolve around routine worker management, resource-production chains, placement optimization, hunger systems, or constant settlement maintenance.

---

## Isaac-Style Room Structure as the Primary Level Format

**Status:** Rejected

GoldKing should not primarily consist of entering isolated rooms, locking the doors, clearing enemies, and repeating the process.

Individual encounters may still use controlled arenas when appropriate.

---

# Major Open Questions

- The royal family's exact supernatural relationship and obligations (the Wanderer is **Established Canon as a character**, but no binding covenant or specific founding encounter is approved)
- Whether a divine conflict contributed to the King's downfall; exact causes and consequences remain unresolved
- Exact founding prophecy and the Gold King's father's background beyond the approved broad history

- Final combat system
- Melee vs. ranged balance
- Exact gold power scaling
- Wealth-driven external danger: which threats respond, how they escalate, and how this is communicated (see 2026-11-14 decision)
- Gold powers (foundational Midas influence and meaningful gold-power development approved as high-level creative direction 2026-12-01; who holds them, source, acquisition, effects, and mechanics remain open)
- Midas/Gilding mechanics
- Travel implementation
- World-map presentation
- Procedural/systemic variation
- Expedition length
- Build crafting
- Permanent character progression
- Exact death/failure rules
- Treasure mechanics (layered acquisition, hidden discovery, contextual/natural wealth, reward variety, and treasure-driven pacing approved as high-level direction 2026-11-28; layered/regional mystery, discovery iceberg, mixed persistence, and ordinary/extraordinary wealth approved conceptually 2026-12-01; chest mechanics, contents, distribution ratios, values, frequency, respawn/persistence rules, and economy remain open)
- Equipment structure
- Final settlement size
- Settlement characters, followers, and specialist services (Experimental Ideas; see Gameplay Foundation §6)
- Whether reputation, influence, or legendary status is communicated mechanically, and how (the opportunity for growing heroic or legendary recognition is approved direction as of 2026-11-28; its mechanics and communication remain open)
- Combat identity: weapons, relic combinations, defensive mechanics (high-level Expressive Adventure Combat philosophy approved 2026-11-27; high-level attack commitment, weighted-strike movement, skill, offense/defense balance, and evasion directions approved 2026-12-02; high-level hybrid evasion, readable multi-enemy pressure, optional precision, input-method parity, and predictable action priority directions recorded 2026-12-03; see Gameplay Foundation §9 for the Pass 01 exceptions and remaining questions)
- Combat targeting and facing: P007 found opponent-focused facing promising (Iterate, 2026-11-17); under investigation as the Combat Controls & Interaction Model (2026-11-27). *Status clarification (2026-12-03):* free-directional combat with optional opponent focus, and player intention over automatic targeting with spatially honest multiple-target attacks, are now high-level Approved Directions (2026-12-03 entries). Pass 01 specified temporary override, toggled retention and release on invalidation. The accepted Pass 02.2 trial uses Hold focus. The production targeting model, acquisition/switching/release, aim assistance, hit processing, and directional precision remain open — see `working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md`
- Expedition milestone layers and regional variety (Experimental Ideas; see Gameplay Foundation §10)
- Whether the settlement becomes a new kingdom
- Potential old-kingdom vs. new-kingdom narrative choice
- Combat presentation: E1-A2 accepted as the Minimum Evaluable Presentation and working baseline (2026-12-04; E1-A3 omitted); quantitative presentation benefits, broader player preferences, animation quality, final asset production and collaborator licensing remain open. *Status note (2026-12-04):* Checkpoint B — Core Combat Refinement approved as a milestone (B1–B6); B1 movement and directional-control planning authorized, implementation not authorized. *Status note (2026-12-06):* B1 accepted as the working baseline (Existing tuning default; physical-controller evaluation and final tuning open); next planning priority at B1 acceptance was B2 — Aiming & Opponent Focus. *Status note (2026-12-21):* Pass 01 direction and bounded local implementation are approved. Physical testing, experimental outcomes, tuning, creative acceptance and Pass 02 gameplay remain open.
- Final visual style
- Final Gold King character design
- Mythological regions
- Major creatures and bosses

---

# Development Principle

> **Chats are the workshop. Project documents are the memory. Playable prototypes are the evidence.**

When playable evidence contradicts an assumption or approved direction, reconsider the design rather than forcing the game to conform to an old document.
