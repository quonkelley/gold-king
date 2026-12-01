# GoldKing — Treasure Design & Discovery Framework

**Version:** 0.1 · **Prepared:** 2026-12-01\
**Status:** Working creative/design reference. Contains established decisions, newly approved creative directions recorded in the Decision Log on 2026-12-01, Strong Recommendations, Experimental Ideas, and Open Questions. Not Established Canon, a feature specification, an approved quest roster, a production milestone, or implementation authorization.\
**Repository location:** `docs/working/GOLDKING_TREASURE_DESIGN_WORKING_v0.1.md`\
**Provenance:** Consolidation of the Gold Collection Research and five-part *Anatomy of a Treasure Discovery* workshop, including the user's approvals through 2026-12-01. Existing sources reviewed: Decision Log and Gameplay Foundation updated 2026-11-29, Early Adventures v0.2, Project Context, Prototype Log, and Research-to-Design Working Reference v0.1.

## Reading key and authority

- **[Approved]** — already recorded Approved Direction, or explicit human approval in the workshop. Newly approved principles name the Decision Log entry (recorded 2026-12-01) that records them.
- **[Canon]** — established narrative/world information in `GOLDKING_CONTEXT.md`.
- **[Recommendation]** — working design guidance, not a finalized requirement.
- **[Experimental]** — candidate content, mechanic, pattern, or example; not an approved feature.
- **[Prototype]** — tested or intentionally provisional implementation; findings are not production specifications.
- **[Open]** — unresolved. **[Deferred]** — postponed, not necessarily rejected. **[Rejected]** — explicitly ruled out by an authoritative decision.

Current explicit instructions from Quon or Jason govern, followed by established canon, approved directions (Decision Log and Gameplay Foundation), recorded prototype evidence, then new recommendations. This document does not independently promote a candidate into canon or authorize implementation. If it conflicts with governing documents, consult the actual decision and resolve the conflict explicitly. Approval of a creative direction is not approval of every illustrative example or suggested technique.

## Contents

1. Creative foundations and evidence
2. Acquisition and layered reward distribution
3. Anatomy of a discovery
4. Regional mystery and the iceberg
5. Environmental discovery language
6. Treasure encounter archetypes and composition
7. Challenge, reward value and pacing
8. Persistence and revisits
9. Mythology of wealth and local consistency
10. Foundational Midas influence and gold powers
11. Mythological concept library
12. Legendary encounter design exercises
13. Reward delivery and expressive presentation
14. Production, prototyping and evaluation
15. Decision register, open questions and reference leads

---

## 1. Creative foundations and evidence

### 1.1 The treasure experience

**[Approved]** GoldKing is an action-adventure about a fallen, gold-loving king who pursues fortunes, discovers a mythic world, grows powerful, and seeks to reclaim his original kingdom. The treasure experience prioritizes:

| Player fantasy | Role | Desired experience |
|---|---|---|
| Fortune Builder | Primary | Accumulate wealth, increase power, rebuild prosperity, see the results of accomplishments. |
| Treasure Hunter | Primary | Discover hidden places, extraordinary objects and forgotten fortunes. |
| Adventurer | Major supporting | Master combat, overcome danger, undertake heroic deeds and meaningful journeys. |
| Collector | Supporting pleasure | Enjoy the immediate sensory satisfaction of gathering valuables. |

GoldKing is not primarily a collectathon. Gold should remain abundant in opportunity, desirable, enjoyable and consequential. It is a source of power and temptation, not a punishment for participating in the core game.

**[Canon]** The King is good-hearted, charismatic, proud and flawed. His obsession led to neglect and a justified removal from power, not a secretly evil nature. His goal is to regain the kingdom; wealth, power, influence, trust and worthiness to rule are distinct. The former confidant now governs as interim Steward, a credible leader rather than an automatic villain. The new settlement grows organically, not as a deliberate replacement kingdom. The Wanderer Between is an ancient independent being associated with thresholds, passage and transformation; no particular covenant, curse or gold power has been established.

**[Approved]** Gold-driven power and potential wealth-driven external danger replace automatic movement penalties from ordinary gold. Combat must be enjoyable independently of its rewards. Expeditions and a persistent, light settlement hub feed each other. Acquiring a fortune and bringing it home are complementary experiences, but neither must always be difficult. The game preserves authored, continuous, open-feeling zones and a controlled elevated camera in a 2.5D presentation.

**[Recommendation]** Evaluate designs through the three pleasures in the Research-to-Design Working Reference: playing (immediate feel), progressing (meaningful results), and playing GoldKing specifically (the King's personality, temptation, folklore, wealth and responsibility). A treasure encounter ideally reinforces more than one.

### 1.2 Prototype evidence and limits

The Prototype Log is authoritative; this summary is interpretive, not new evidence.

| Prototype | Relevant lesson | Limitation / implication |
|---|---|---|
| P002 Gold Collection | Floating proximity pickups were readily recognized; collection was natural, but feedback and overall experience had room to improve. Grounded flat coins were less recognizable. | Two sessions by one developer, not independent player validation; pickup presentation remains provisional. Does not prove scattered pickups should be the primary wealth source. |
| P003 Gold Power vs. Burden | Increasing strike power was promising; the speed trade-off prompted concern about long-term traversal and gold desirability. | Nov 14 direction supersedes automatic ordinary-gold movement burden. Exact power and danger behavior remain open. |
| P004 Gold Spill & Theft | A readable thief, chase and recovery created urgency; avoidance was useful. | One bounded scenario and developer tester; movement-based, not a validated combat theft system or general loss rule. |
| P005 Mini Expedition / Extraction | A branched expedition with optional rewards and return decisions was promising. | Extraction reward satisfaction and replay motivation needed improvement; no validated optimal risk or return pattern. |
| P006 Meaningful Extraction Rewards | Secured gold, merchant and purchase provided a promising integrated benefit. | Individual feature effects not isolated; prototype sword and price are not production values. |
| P007 Combat Foundation | Lightweight opponent focus improved one developer's perceived control and engagement. | Targeting and combat design remain unresolved; no final lock-on or aiming mechanics. |

The foundational P001–P007 cycle concluded 2026-11-17. The First Integrated Playable is in planning, with no authorized scope, specification, architecture or implementation. Future focused experiments may be proposed when they answer meaningful uncertainties.

## 2. Acquisition and layered reward distribution

### 2.1 Separate the design questions

**[Recommendation]** Distinguish four aspects of treasure rather than collapsing them into a pickup system:

- **Acquisition:** why and where wealth becomes available (exploration, combat, service, environmental discovery, etc.).
- **Physical collection/delivery:** how the player receives it (pickup, chest spill, direct transfer, item interaction).
- **Feedback:** how the player perceives success, quantity, significance and character response.
- **Ownership/persistence:** when rewards become carried, secured, lost, renewable or permanently discovered.

A chest is a container/delivery mechanism; a hidden cache is an encounter pattern. Both can use the same reward delivery and bookkeeping.

### 2.2 Acquisition portfolio

**[Approved]** The layered/hybrid approach was chosen on 2026-11-28. Do not reopen the scattered-only versus concentrated-only versus hybrid selection experiment without a genuine reason; it was a chat proposal, never an authorized prototype. Test the quality of the layered approach, not whether to adopt it from scratch.

| Source | Direction and constraints |
|---|---|
| Scattered loose gold | Supporting source; occasional immediate pleasure, movement reward, clues or guidance toward landmarks, checkpoints and larger finds. Not continuous coin carpeting. |
| Chests, strongboxes and caches | Substantial or modest discoveries; retain uncertainty of contents. Exact interaction and authored/randomized balance open. |
| Hidden treasure | Important, relatively uncommon, varied in value; some discoveries have no explicit indicator or trail. |
| Enemy-associated wealth | Contextual to possessions, behavior, ecology or motives; not universal defeat drops. A creature can carry, collect, guard, steal or abandon valuables. |
| Natural deposits and nuggets | Usually uncommon and geographically appropriate; one or two exceptionally rich regions is a preference, not a fixed world requirement. Light mining/pickaxe experimental. |
| Knowledge-based hunting | Essential avenue for discovery; NPCs may have different expertise. Merchant not sole source. Specific maps, tracking and specialists experimental. |
| Quests, services, commerce and heroic deeds | Meaningful progression, equipment, wealth and recognition; support organic settlement growth. Exact systems open. |
| Mythological windfalls | Important creative opportunity; specific sources, objects, properties and conditions experimental. |
| Breakable scenery | Deferred pending later testing; make rewards worthwhile if eventually used, rather than incentivizing indiscriminate destruction. |

Gold should be plentiful in potential opportunities, not effortless supply. Major gains generally require some combination of observation, navigation, combat, preparation, knowledge, environmental effort or accomplishment. Include easy moments as contrast.

**[Experimental]** A simple natural deposit might release loose nuggets when struck with a reusable pickaxe obtained from a merchant or elsewhere. No durability, refining, mining skill tree or bulk ore inventory is assumed. A Glimmer group might hint at nearby wealth by its presence or behavior; this is not a universal rule that Glimmers always guard gold.

### 2.3 Treasure distribution as level design

**[Approved]** Placement, access, reward significance and route shape curiosity, navigation, temptation and return decisions. A sparse trail may lead somewhere important, but some branches should have independent discoveries and some evidence should lead to people, places or stories rather than money. Avoid teaching that every conspicuous prop is a guaranteed jackpot.

**[Recommendation]** An early authored test area might contain a modest loose-gold opportunity, a visible strongbox, an unmarked cache, contextual guarded treasure, and optionally a natural source. This is a candidate composition, not a required roster or numeric allocation. No gold ratios, prices, values or spawn frequencies are finalized.

## 3. Anatomy of a discovery

**[Recommendation]** Use seven stages as a flexible design lens. They can collapse into a second for a loose coin, or span several expeditions for a legendary hunt. Not every stage needs a separate action or system.

| Stage | Player question | Design purpose |
|---|---|---|
| Spark | What's that? | Attract attention through a clue, surprise, landmark or encounter. |
| Promise | Could something valuable be there? | Create an expectation or personal goal. |
| Pursuit | How do I get there? | Turn curiosity into intentional action. |
| Obstacle | Can I overcome this? | Introduce meaningful effort or uncertainty. |
| Revelation | What have I found? | Reveal the nature, value or meaning of a discovery. |
| Acquisition | It's mine! | Deliver a legible, enjoyable reward. |
| Aftermath | What can I do with it now? | Create consequences, new opportunities, safe return or satisfaction. |

Emotional pacing may move from ordinary journey to curiosity, anticipation, tension, revelation, acquisition and pride. This is a design hypothesis, not measured emotion data. Some discoveries should surprise immediately; others build anticipation slowly; some culminate in the return home rather than opening a container.

### Four treasure mysteries

| Mystery | Core question | Example |
|---|---|---|
| Location | Where is it? | Rumor of a forgotten cache. |
| Access | How can I reach it? | Visible strongbox beyond a damaged route. |
| Reward | What's inside? | Unopened chest of uncertain contents. |
| Meaning | What have I actually found? | A golden object with a deeper historical or living significance. |

A discovery can answer one question and introduce another. The Sunseed's approved creative direction illustrates meaning mystery: the King, merchant and creatures see different forms of value in an apparently valuable object. The object's exact origin, biology and resolution remain open.

## 4. Regional mystery and the iceberg

**[Approved — Decision Log 2026-12-01, Layered & Regional Mystery]** Layered Mystery is the foundation, Regional Mystery supplies variety, and occasional Deep Mystery adds significant hidden depth. Mystery belongs throughout the game but is not required in every encounter. The primary adventure remains a straightforward, exciting action-adventure for players who do not investigate every secret.

### 4.1 Regional identities

**[Experimental]** These are illustrative regional moods, not approved geography, names or content requirements.

| Regional character | Mystery intensity | Experience |
|---|---|---|
| Welcoming countryside | Usually low | Familiar roads, friendly communities, practical quests, occasional secrets. The Shire is an inspiration for mood, not a location to reproduce. |
| Forgotten lands | Moderate | Historical ruins, abandoned routes, artifacts, stories of prior civilizations. |
| Forbidden/haunted woodland | Often high | Unusual behaviors, unsettling folklore, anomalies and hidden places. |
| Mythological sanctuary | Potentially deep | Strange phenomena, extraordinary discoveries, knowledge-driven mysteries. |

Mystery and physical danger are separate axes: a bandit fortress can be difficult but familiar; a peaceful sanctuary may be deeply mysterious. Regions can contain contrasting pockets of mystery. Even an ordinary village might conceal a legendary secret.

### 4.2 The discovery iceberg

**[Approved — Decision Log 2026-12-01, Iceberg of Discovery & Diverse Treasure Challenges]** Design a world with accessible visible adventure and optional hidden depth. Players should increasingly suspect that there is more to the world than they initially saw.

| Depth (working lens) | Player experience | Content examples |
|---|---|---|
| Adventure | Enjoy the visible world | Combat, visible chests, practical quests. |
| Curiosity | Investigate the overlooked | Hidden paths, small caches, environmental hints. |
| Understanding | Read the world's relationships | Creature behavior, connected lore, remembered geography. |
| Revelation | Discover something extraordinary | A legendary secret, a long-form hunt, an unexpected truth. |

These are not progression tiers, a required content ratio or a difficulty ladder. Avoid over-signposting every valuable discovery. Completion counters and secret tracking remain open; a blanket requirement to show or hide them is not approved.

### 4.3 Hidden-content production philosophy

**[Approved creative preference — Decision Log 2026-12-01, Iceberg of Discovery & Diverse Treasure Challenges]** Content is not automatically a poor investment because most players may never find it. Evaluate creative value, thematic fit, cost, reuse and playtest evidence on a case-by-case basis. Cut, rethink or expand a secret when its own merits justify it. Avoid building a second complete game beneath the visible one merely to achieve depth.

**[Recommendation]** Reuse existing spaces, objects, clues and relationships when they produce meaningful discoveries; invest in bespoke content when its experience warrants it. A concealed path, remembered rumor or reinterpreted landmark can be powerful at modest cost. A secret region or legendary boss may be expensive yet worthwhile. Production estimates are relative judgments, not schedules.

## 5. Environmental discovery language

**[Recommendation]** Help players learn to read the world rather than relying on universal markers.

| Clue family | Example |
|---|---|
| Visual | Reflections, gaps, worn stone, unusual lighting, partially visible objects. |
| Auditory | Water behind a wall, metallic rattling, creature sounds, distant machinery. |
| Behavioral | Creatures carrying valuables, visiting a place, guarding a nest, reacting to an object. |
| Geographical | An old road, abandoned stair, bridge or structure whose purpose suggests another route. |
| Informational | Conversation, fable, map, inscription, ledger, conflicting historical accounts. |
| Anomaly | A pattern that does not fit the surrounding environment or normal expectations. |

A clue's strength can vary: explicit guidance → noticeable hint → subtle suggestion → knowledge-dependent clue → deep connection across discoveries. These are creative options, not an implemented scoring or visibility system.

### Design guardrails

- Teach useful exploration habits through occasional rewarding discoveries; e.g., a coin around a corner reveals a cache, later a similar unmarked corner rewards independent curiosity.
- Conceal routes through comprehensible geography and the controlled camera; avoid random invisible collision tests or mandatory pixel hunting.
- Knowledge should often help the player understand a route, not act as an artificial permission flag. Finding a treasure before hearing its rumor can be valid; exceptions may be narratively justified.
- A rumor may be reliable, incomplete, distorted or mistaken. Provide enough consistent evidence that investigation can be rewarding. Avoid a world where everything is meaningless misdirection.
- Do not require color, sound or tiny details alone for essential progression. Consider readable alternatives, optional assistance and camera/contrast accessibility when designing actual encounters.
- Not every mystery needs a solution, but mysteries designed to have a solution should be fair to investigate. Dedicated puzzle mechanics remain deferred.

## 6. Treasure encounter archetypes and composition

**[Experimental]** All twelve archetypes form a candidate creative library, not a fixed roster or twelve systems. Priority for creative development is separate from authorization to prototype.

| # / Pattern | Primary feeling | Encounter recipe | Relative production cost and main risk |
|---|---|---|---|
| 01 Overlooked Cache | Glad I looked | Concealed alcove, optional detour, modest or substantial reward. | Low; avoid compulsive wall checking. |
| 02 Visible Promise | I'll figure out how to get that | See a desirable object; discover another route, approach or opportunity. | Low–moderate; avoid confusing or impossible-looking navigation. |
| 03 Trail of Evidence | Something happened here | Disturbed cargo, coins, tracks or debris imply an event worth investigating. | Low; avoid guaranteed jackpot trails. |
| 04 Guarded Fortune | I earned this | A creature or enemy protects, carries or occupies a valuable resource. | Low–moderate with reused combat; avoid mandatory fights for every reward. |
| 05 Forgotten Fortune | What happened here? | Treasure linked to an old toll station, shrine, institution or community. | Moderate; avoid lore exposition without a satisfying find. |
| 06 Rumored Treasure | I finally found it | Information prompts a voluntary hunt; geography and memory help locate the prize. | Low–moderate authored; full tracking/map systems raise scope. |
| 07 Living Treasure Trail | Where is that creature going? | Observe a creature carrying or seeking something; follow behavior to a discovery. | Moderate–high; systemic scavenging may be overkill. |
| 08 Natural Windfall | There's real gold here | Find rare nuggets, exposed deposits or an exceptional natural source. | Low for pickups, moderate for simple mining; avoid resource-grind identity. |
| 09 Unexpected Reward | I wasn't expecting that | A seemingly ordinary opportunity yields a distinctive object, weapon or utility. | Variable; unique equipment can be expensive. Avoid default rarity systems. |
| 10 Impossible Hoard | I want as much as I can take | Extraordinary visible wealth with decisions about pursuit, exposure or return. | Moderate–high; avoid punishment disguised as temptation. |
| 11 Mythological Windfall | This is extraordinary | Treasure linked to a strange creature, local phenomenon, relic or legend. | Variable; favor coherent local rules over arbitrary magic. |
| 12 Hero's Reward | My actions mattered | Helping others, recovering cargo or extraordinary feats earn wealth, gear, information or opportunities. | Moderate; avoid quest chores or equating fame with moral worth. |

### 6.1 Leading patterns for continued development

**[Approved creative priority — Decision Log 2026-12-01, Iceberg of Discovery & Diverse Treasure Challenges]** Develop the Overlooked Cache/Visible Promise, Rumored Treasure, Guarded Fortune/Living Treasure Trail, Impossible Hoard, and Mythological Windfall first while keeping future patterns compatible. Hero's Reward is already represented in the merchant-led early-adventure direction. Other archetypes remain valuable candidates, not rejected or obsolete.

| Pattern family | Simple / minimum expression | Developed / expanded expression |
|---|---|---|
| Overlooked Cache | Hidden chest behind geometry. | Concealed service route; later, related overlooked sites connected by history. |
| Visible Promise | Visible chest with an alternate route. | Occasionally give a guarded approach and an observant detour; neither requires a new ability. |
| Rumored Treasure | One practical clue from a traveler. | Multiple reliable/incomplete/distorted accounts that reinterpret geography. |
| Guarded Fortune / Living Trail | Authored creature guarding a cache or carrying an object. | Recognizable behaviors lead to several different discoveries; systemic behavior only if justified. |
| Impossible Hoard | Large visible reward behind a challenge. | Time, threat or journey pressure creates a choice about how much to pursue; potential boss relationship. |
| Mythological Windfall | An unusual object with a recognizable folklore allusion. | A region or creature whose local rules, history and wealth interact. |

### 6.2 Composable encounters, not rigid classes

**[Recommendation]** Author a treasure encounter from independent components:

| Component | Design question | Example options |
|---|---|---|
| Discovery | How does the player learn of the opportunity? | Visible reward, rumor, evidence, behavior, anomaly, accidental find. |
| Access | What stands between player and reward? | Navigation, combat, preparation, knowledge, environmental challenge, nothing. |
| Reward | What makes the find valuable? | Gold, treasure, equipment, utility, relic, information, opportunity. |
| Delivery | How is it received? | Pickup, opened container, interaction, NPC reward, other contextual method. |
| Consequence | What changes afterward? | Wealth, capability, danger, new goal, recognition, or simply satisfaction. |

Components are a creative checklist, not an entity-component API, procedural generator, inheritance hierarchy or database schema. Archetype labels may overlap; do not force an encounter into one class. Implement the smallest shared capabilities justified by actual use cases, with reward delivery reasonably independent of the source. Do not build a universal encounter framework before playable examples reveal genuine commonality.

**[Experimental example: The Golden Roots]** A traveler mentions a supposed buried treasury. Glimmers near an ancient tree carry shiny objects; an observant player finds an overlooked route beneath its roots. Natural gold and an old chamber create a discovery, defensive creatures add a potential challenge, and a ceremonial chest yields an unexpected object. The King may continue or return with the haul. This combines rumored treasure, creature clues, hidden route, natural windfall, guarded and forgotten fortune, and unexpected reward. It is not an approved location, Glimmer behavior, quest or mining mechanic. A simpler version could use a cache and existing movement alone.

## 7. Challenge, reward value and pacing

### 7.1 Diverse strengths and fair effort

**[Approved — Decision Log 2026-12-01, Iceberg of Discovery & Diverse Treasure Challenges]** Treasure challenges should vary in type, difficulty and frequency so different kinds of players can succeed. Combat is substantial but not the sole route to wealth. Observation, navigation, knowledge, preparation, environmental challenges, strategic decisions and survival can be meaningful forms of effort. Occasional alternative approaches are desirable candidates, not a mandate for every encounter to have multiple solutions.

**[Recommendation]** Use an effort/significance heuristic:

| Effort | Reward significance | Desired effect |
|---|---|---|
| Low | Low | Small pleasure, immediate gratification. |
| Low | High | Rare lucky windfall or surprising find. |
| High | High | Earned fortune, mastery and accomplishment. |
| High | Low | Occasional disappointment, joke, or narrative payoff; use sparingly. |

Avoid habitual high-effort, low-value outcomes that teach players not to explore. A small monetary reward may still have substantial informational or personal significance. The heuristic is not a formula, fixed reward guarantee or approved economy balance.

### 7.2 Multiple forms of value

**[Approved — Decision Log 2026-12-01, Iceberg of Discovery & Diverse Treasure Challenges]** Treasure can matter for reasons beyond price. Consider monetary, functional, informational, historical, personal and mythological value. These dimensions overlap and do not add inventory categories or formal stats.

Examples: a useful blade changes how a player fights; a map changes what they know; a royal seal reveals history; a modest heirloom matters to a community; a strange egg evokes a fable. An object's story, utility or relationships can make it worth more to a particular character than its market price. Do not turn every treasure into a moral choice or every artifact into a passive stat bonus.

### 7.3 Discovery scales and expedition rhythm

**[Recommendation]** Vary small pleasures, meaningful discoveries, memorable encounters and legendary finds. These are experience scales, not item rarities. A legendary find may be an enormous fortune, an accomplishment, a rare possession, a revelation or a combination. A small item with a memorable story can be more significant than a large pile of coins.

**[Approved]** Preserve the desire to push farther and the satisfaction of successful return. Some major rewards should be enjoyed without a new obstacle; not every chest is a trap, not every homecoming a fight. The player should occasionally be able to take an enormous fortune and succeed. Greed is an enticing choice, not always the wrong answer.

### 7.4 Impossible Hoard pressure ingredients

**[Experimental]** Time pressure (a temporary opportunity), threat pressure (exposure to a guardian or other danger), and journey pressure (greater rewards farther into dangerous territory) are useful options, individually or together. Journey and threat pressure fit the existing expedition direction particularly well. Avoid mandatory countdowns and universal escalation. Players should have enough information to assess the risk, even if the result is uncertain. No forced boss chase, spawning formula, loss rule or balance values are established.

## 8. Persistence and revisits

**[Approved — Decision Log 2026-12-01, Mixed Treasure Persistence]** Pursue a mixture of permanent discoveries, renewable opportunities and emergent discoveries rather than one universal reset rule.

| Working behavior | Purpose | Examples (experimental) |
|---|---|---|
| Permanent discovery | Preserve uniqueness, continuity and significance. | A recovered legendary artifact, important secret or narrative revelation. |
| Renewable opportunity | Support repeat visits and ongoing prosperity. | Ordinary wealth sources, commerce, plausible recurring creature encounters. |
| Emergent discovery | Make familiar places newly interesting. | New knowledge, a tool, changed circumstances, a story development, or a previously overlooked path. |

A treasure can be permanent as a discovery but remain unsecured as an item; these are distinct concepts. A player can learn a secret without acquiring its reward. An emergent opportunity might have always existed, with no game-state change. Do not treat knowledge as a permission flag by default.

**[Open]** Exact respawn and replenishment conditions, unsuccessful expedition behavior, whether a unique item can be recovered after loss, item ownership, checkpoints, persistence data, farming/balance, and authored/systemic variability. The existing loss-of-entire-unsecured-haul rule is still a Prototype Assumption. No reset model, save-state architecture or resource timers are approved.

## 9. Mythology of wealth and local consistency

### 9.1 Adaptation philosophy

**[Approved — Decision Log 2026-12-01, Folklore-Inspired Treasure & World Identity]** Deliberately draw from existing folklore, mythology, fables and fantasy. Recognizable allusion, reinterpretation and structural inspiration may coexist. Make borrowed ideas feel natural to GoldKing rather than forcibly importing an entire unrelated myth or fictional world. Midas is foundational, not merely one reference among many.

- Direct allusion: a golden egg evokes Aesop without retelling the entire fable.
- Reinterpretation: a legendary hoard guardian has its own distinctive reasons for possessing wealth.
- Structural inspiration: an extraordinary landscape follows locally understandable conditions inspired by an old myth, with new characters and history.

Treat culturally distinct traditions respectfully. Use historical sources for accurate attribution; modern fictional designs, translations and visual assets require appropriate rights review before production. No specific tradition, deity, character or location is automatically canon.

### 9.2 Ordinary and extraordinary wealth

**[Approved — Decision Log 2026-12-01, Ordinary & Extraordinary Wealth]** Ordinary gold, extraordinary gold and mythological treasures coexist as a conceptual worldbuilding model.

| Concept | Meaning |
|---|---|
| Ordinary gold | Naturally occurring gold, coins, jewelry and conventional material wealth. |
| Extraordinary gold | Gold produced, transformed or influenced by unusual phenomena; may have monetary and additional significance. |
| Mythological treasure | An extraordinary object whose significance can extend beyond its material composition or price; need not contain gold. |

These are not currencies, formal item types, finalized material properties or a declaration that all ordinary gold is supernatural. Their boundaries may overlap. Existing Gold / Treasure / Special Items & Relics loot philosophy remains unchanged.

**[Recommendation]** Consider six overlapping origins when developing a discovery: natural (physical deposits), biological (living creatures), crafted (extraordinary skill), supernatural (transformation or unusual phenomena), historical (accumulated wealth), and unknown/disputed. These are questions for writers/designers, not a cosmological taxonomy or mandatory game data field.

### 9.3 Local supernatural rules

**[Approved — Decision Log 2026-12-01, Local Supernatural Consistency]** Prefer coherent local rules for particular treasures, powers, creatures and phenomena. A golden tree may produce fruit under understandable conditions without a universal magic explanation. The player can learn how a phenomenon behaves through observation, while its deeper origin remains unknown. Gameplay-critical power behavior should be readable; mythological significance can remain mysterious.

Seven approved creative principles (recorded in the Decision Log, 2026-12-01):

1. Ground wonder in the world — relate extraordinary wealth to environments, creatures, people and history.
2. Favor local consistency — phenomena should behave coherently without a comprehensive magic system.
3. Preserve wonder — not every supernatural question needs a definitive answer.
4. Make mythology playable — inspire interactions, discoveries, challenges and rewards rather than only lore text.
5. Give wealth multiple meanings — cultures and creatures can value the same thing differently.
6. Keep gold desirable — supernatural wealth is not automatically cursed or punitive.
7. Protect the King's agency — supernatural events must not erase responsibility for his neglect and choices.

The mythology iceberg follows experience → observation → understanding → origin. These depths are optional creative lenses, not a lore progression system. Unknown explanations need not make mechanics arbitrary.

### 9.4 Folklore ecology

**[Recommendation]** Convey relationships between extraordinary wealth, creatures, people and landscapes through authored content before building simulations. A golden tree might offer shelter or resources to creatures, attract treasure hunters, feature in a local ritual and interest merchants. The player may encounter those relationships without an actual dynamic economy or ecosystem.

Creature motivations worth exploring: attraction, survival, territory, memory, duty, obsession, commerce, supernatural connection. Ask what the creature values and why. A guardian may protect a treasure that matters for entirely nonmonetary reasons. The approved Glimmer foundation (seed-gathering, scavenging, reflective objects, territory and protection) remains the starting point; specific gold-seeking, deposits and carried-object behaviors are experimental. The Sunseed is an existing opportunity to explore differing values, not proof of a finalized supernatural ecology.

**[Experimental]** A gold-rich river might support prospectors, merchants, craftspeople, sacred traditions, ruined settlements and competing origin stories. Regions may have distinctive histories and economic relationships without simulating industry, population or prices. Real-world cultural inspirations are not interchangeable templates.

### 9.5 Wealth generation without undermining adventure

**[Open]** Can particular powers or sources create spendable gold? How do they affect the expedition and settlement economy? Recurring wealth is not inherently a problem, but passive or easily farmed generation could displace the primary treasure-hunting fantasy.

**[Experimental options]** Selective targets; temporary gilding; limited opportunities; context-dependent access; natural renewal; meaningful resource trade-offs. Do not impose these as approved restrictions. Prefer limitations that feel inherent to the phenomenon, where they are useful. A player should be able to become spectacularly wealthy; the design goal is that becoming wealthy remains interesting.

## 10. Foundational Midas influence and gold powers

**[Approved — Decision Log 2026-12-01, Foundational Midas Influence & Gold Powers]** The Greek myth of King Midas is the original inspiration on which GoldKing's story is built. The King's greed, folly and downfall deliberately draw from it. The golden touch, gold powers and a recognizable river motif associated with washing away the power are important creative directions. Quon favors the possibility of an active player-wielded power, especially a combat ability, but has explicitly left the source, acquisition, timing, effects and exact mechanics open for a dedicated future investigation.

In the Midas tradition as told in Ovid's *Metamorphoses* XI, hospitality leads to a divine gift, delight in transformation gives way to unintended consequences, and washing in the Pactolus removes the power and explains the river's gold. These story elements inspire GoldKing but are not events established in its canon. Do not conflate Ovid's account with every version of the myth.

### Creative directions to retain, not implement

| Candidate expression | Potential purpose |
|---|---|
| Environmental or historical evidence of gilding | Foreshadow transformation and create discoveries. |
| Artifact or temporary blessing | Allow situational experiences with extraordinary gold. |
| Active, controllable player power | Leading preference for later exploration, particularly combat. |
| Gilding, golden stasis, empowerment, golden shatter | Experimental ability ideas only; no approved effect or resource behavior. |
| Environmental transformations | Potential future exploration use; avoid prematurely creating puzzle systems. |
| Legendary acquisition / transformation | Possible major narrative or treasure-discovery event. |
| River motif | Meaningful future place/event associated with Midas's washing-away story; exact relationship to King's powers unresolved. |

**[Open]** Who possesses gold powers, whether ordinary carried gold fuels them, how they are obtained, when they occur, whether permanent or temporary, controls, combat/exploration interactions, effect limits, currency generation, narrative consequences, relinquishment or transformation, and whether a literal Midas-like curse exists.

The Wanderer, a different supernatural being, a treasure, or a discovered phenomenon could be candidates for the power's origin; none is preferred as a settled answer. The Wanderer's established association with transformation does not grant unlimited authority over it. The Lady of Windfalls remains an earlier speculative character, not a confirmed god or power source. No pantheon or universal magic system is defined.

**Guardrail:** do not rewrite the established downfall as a magical accident or solve the King's arc by removing his love of gold. A Midas-inspired river is important, but the King washing away his own powers is not established canon. The existing gold-power/wealth-danger design and supernatural powers are related investigations, not automatically the same mechanic.

## 11. Mythological concept library

**[Experimental]** Preserve these ideas as creative candidates rather than approved content. Costs are relative and vary with scope. Historical inspirations are research leads (see §15), not licenses to copy modern adaptations.

| Concept | Inspiration and premise | Minimum / expanded possibility | Main guardrail |
|---|---|---|---|
| Golden Egg | Aesop's goose; a rare egg makes a seemingly fictional tale tangible. | Special treasure → bird-related hunt → regional folklore of recurring abundance. | No passive income, pet/breeding system or fixed biological property. Differentiate from Sunseed. |
| Gilded Orchard | Hesperides; extraordinary fruit associated with a protected place. | One unusual fruit and location → layered orchard legend and creature relationships. | No universal magical plant simulation or finalized connection to Sunseed. |
| River of Fortune / Golden Tributary | Pactolus; naturally found gold with competing explanations of its source. | A small river discovery → regional identity and deep mystery → possible Midas motif. | Not approved geography or a fixed origin of the King's power. |
| Keeper of a Thousand Fortunes | Fáfnir and treasure guardians; a creature's hoard expresses its history and motives. | Authored guarded cache → spectacular legendary boss-associated hoard. | Not all bosses need hoards; no specific boss or forced combat/collection overlap. |
| Fortune That Moves | Hidden-treasure and trickster folklore; elusive wealth-bearing figure. | A few authored sightings → a lively pursuit or mystery. | No required dynamic NPC pursuit or a predetermined Wanderer connection. |
| Hammer of Hidden Wealth | Uchide no Kozuchi; a legendary tool reveals or releases hidden value. | One contextual interaction → a utility relic with revisitation opportunities. | No universal mining, transformation or currency generator. |
| Wealth of the Forgotten City | Lost-fortune legends and divergent cultural meanings of wealth. | Ruins and artifacts → clues about a civilization → optional larger hidden region. | High cost if fully realized; preserve cultural coherence and avoid implying canon. |
| Teller of Small Truths | Aesop-inspired wandering storyteller; gathers tales, some of which contain clues. | Occasional authored appearances → recurring storyteller whose fables acquire new meanings. | Not an approved character, all-knowing narrator, obligatory quest system or second Wanderer. |

### Additional artifact and folklore seeds

**[Experimental]** A Merchant's Scale that reacts to unusual materials; Wanderer's Coin that behaves strangely near thresholds (no canon connection approved); Sunlit Chalice with a contextual environmental response; Unfinished Crown carrying historical clues; gilded leaves, fruit or branches; a golden egg of unknown composition. Names and functions may change or be abandoned. A treasure can be valuable without a mechanical effect. Unusual utility may create a second revelation long after acquisition.

The storyteller could be an ordinary mortal with independent motives, humor and imperfect knowledge, distinct from the Wanderer's established supernatural character. Some tales could be true, exaggerated, allegorical or misunderstood. A few long-form legends could unfold from story → artifact → conflicting account → geographical connection → discovery → accomplishment across multiple visits or regions. Not every fable must conceal a quest, and not every legend needs to be resolved.

## 12. Legendary encounter design exercises

**[Experimental]** These five exercises illustrate combinations of principles. None is approved content, an assigned prototype, a production quest, a final map or a finalized reward. Dialogue is illustrative. Existing Adventure 01 remains unchanged. The river, tributary and related gold-rich-region concepts are variations of a shared idea, not separate required locations.

### 12.1 The Forgotten Treasury

**Fantasy:** Treasure Hunter. **Mystery:** Layered. **Patterns:** Visible Promise, Overlooked Cache, Forgotten Fortune, optional Rumored Treasure. **Relative cost:** Low–moderate.

- **Hook:** An abandoned toll tower beside an active trading road. The King recognizes that historical commerce implies revenue. A chest can be seen through a broken opening.
- **Pursuit:** The obvious approach is inaccessible. Exploring the exterior reveals an old service passage; optional information may make the route easier to interpret.
- **Revelation/acquisition:** Discover an old treasury with ordinary gold, a ceremonial toll seal and possibly information about former trade routes. The reward is substantial enough to make the detour satisfying, not a fixed number.
- **Aftermath:** The seal could be a valuable object or invite historical interpretation by a knowledgeable character. Players need not pursue that layer to enjoy the treasure.
- **Character beat:** “A toll station without a treasury? Impossible. Even incompetent administrators know where to keep the money.” A hint of royal competence, not an automatic solution to all secrets.
- **Minimum playable expression:** One road branch, visible chest, discoverable alternate route, gold collection and feedback. No required combat, puzzle or new ability.
- **Risks:** Camera concealment becomes unfair; dialogue gives away the route; payoff fails to justify exploration. Check route readability and whether players investigate voluntarily.

May inform early exploration exercises, potentially related to the existing experimental Broken Beacon/toll-cache material, without merging the two or changing Adventure 01.

### 12.2 The Keeper's Hoard

**Fantasies:** Fortune Builder, Adventurer. **Mystery:** Layered to deep. **Patterns:** Impossible Hoard, Guarded Fortune, Rumored Treasure. **Relative cost:** High for a bespoke boss.

- **Hook:** Stories of a legendary creature and its wealth surface during ordinary adventures. A recovered object, traveler account or depiction foreshadows its scale.
- **Pursuit:** The player locates the creature's domain and sees the fortune before fighting. Possible guardian motives include memory, territory, duty, historical collecting or obsession; choose none yet.
- **Three alternative structures:** Guardian (confrontation before acquisition, treasure as victory); Contested Hoard (accessible wealth during combat, possible tactical advantage and exposure); Pursuit (acquisition awakens/attracts a threat, confrontation or escape afterward). A Living Fortune, where the creature embodies extraordinary wealth, is another future boss pattern.
- **Reward:** An exceptional physical fortune, potentially distinctive objects. After a difficult fight, allow celebration and collection without automatically creating another obstacle. The King may briefly lose his composure with delight.
- **Minimum expression:** A guarded reward using an existing enemy or small encounter can test anticipation and celebration; no new boss is required to learn that lesson.
- **Risks:** Reward distracts from combat; collecting coins mid-fight becomes obligatory; boss quality is propped up by loot; spectacular wealth breaks future motivation. Reserve the full boss for the dedicated boss/combat investigation.

Boss-linked hoards are a favored experimental idea, not an approved boss roster or mechanic. Time, threat and journey pressures may be used independently of bosses.

### 12.3 The Golden Egg

**Fantasy:** Treasure Hunter. **Mystery:** Layered with optional deeper mystery. **Patterns:** Rumored Treasure, Living Treasure Trail, Mythological Windfall, Unexpected Reward. **Relative cost:** Low–moderate.

- **Hook:** A storyteller recounts a fable about a bird that lays golden eggs. No required marker or quest unlock. The King's interest is obvious; the player may regard it as entertainment.
- **Pursuit:** Later, the player finds an unusual bird and may discover a nesting place through observation or independent exploration.
- **Revelation:** One golden egg among ordinary eggs makes the earlier story suddenly meaningful. Even players who never heard the fable can enjoy the strange find.
- **Aftermath:** Candidate options: valuable collectible, historical curiosity recognized by an NPC, unusual relic, or lead toward more folklore. No fixed property is required for the first expression.
- **Character beat:** “A business opportunity with a shell.” The King's enthusiasm can be funny without forcing a repeated moral lesson.
- **Minimum expression:** A brief optional story and a recognizable item in an authored location, with a discovery reaction. A moving bird, nest ecology, quest tracking and passive production are not required.
- **Risks:** Repeats the Sunseed's narrative role; prior tale is forgotten or too explicit; a unique item has no satisfying significance. Emphasize folklore becoming tangible rather than another competing-value incident.

### 12.4 The Gilded Mystery

**Fantasy:** Treasure Hunter. **Mystery:** Deep. **Patterns:** Forgotten Fortune, Mythological Windfall, Rumored Treasure, possible Visible Promise. **Relative cost:** Moderate–high.

- **Hook:** The King or merchant encounters remarkably detailed golden leaves, fruit or branches that seem unlike normal craftsmanship.
- **Pursuit:** Discover similar objects whose distribution suggests an earlier event; follow geographical and environmental evidence to a secluded location.
- **Revelation:** An apparently gilded garden or site preserves traces of an extraordinary transformation. Its arrangement may communicate what occurred without exposition.
- **Reward/aftermath:** Collect a meaningful object and perhaps clues to a deeper supernatural history. The exact phenomenon, age and connection to the King remain unresolved.
- **Minimum expression:** A few transformed props, a hidden site and legible clues; no player gold power, real-time material transformation or puzzle mechanic required.
- **Risks:** Arbitrary magical scenery; every golden prop expected to be lootable; the site prematurely becomes a required power-unlock event. Separate environmental storytelling props from collectible objects clearly.

Could inform later gold-power and narrative workshops; must not decide when, where or how the King acquires powers.

### 12.5 The River That Carries Gold

**Fantasies:** Fortune Builder, Treasure Hunter. **Mystery:** From straightforward to deep. **Patterns:** Natural Windfall, Rumored Treasure, Mythological Windfall, Living Treasure Trail. **Relative cost:** Moderate–high for a complete region.

- **Hook:** A region is known for unusual river wealth. Communities, prospectors, merchants and craftspeople offer practical opportunities.
- **Surface adventure:** Explore the river, find rare nuggets, help characters, uncover caches and encounter threats. Enjoy the region without solving its mysteries.
- **Curiosity:** Creatures carry unusual objects; deposits or gilded artifacts appear in surprising locations.
- **Understanding:** Competing natural, historical and supernatural origin stories point toward old routes, tributaries or landmarks upstream.
- **Deep revelation:** A source or extraordinary site may provide evidence of transformation, a submerged treasury, natural geology or some other explanation. None is chosen.
- **Aftermath:** The region may become meaningful across revisits, including possible later narrative relevance to the Midas-inspired river motif. The King might return with a different purpose from his original pursuit of wealth.
- **Minimum expression:** One compact stream stretch with a natural discovery and an optional unusual clue. Full region, settlements, unique ecology and power-related narrative are expanded possibilities.
- **Risks:** Overly abundant gold makes expeditions redundant; region production becomes too large; one speculative origin is mistakenly canonized. Keep exact wealth density, origin and powers open.

This is not confirmation that the King gains, loses, relinquishes or changes his powers here. That belongs in the dedicated powers/narrative discussion.

### 12.6 Relative creative priorities

| Exercise | Strength | Suggested future discussion (not authorized scope) |
|---|---|---|
| Forgotten Treasury | Exploration and low-dependency authored discovery | Early treasure/level-design experiments |
| Keeper's Hoard | Spectacle, combat, temptation | Boss-design chat |
| Golden Egg | Folklore recognition at modest scope | Special treasures and storyteller development |
| Gilded Mystery | Transformation, environmental storytelling | Gold powers and mythology chat |
| River That Carries Gold | Regional identity, Midas motif, natural wealth | Regional/narrative worldbuilding |

## 13. Reward delivery and expressive presentation

**[Approved]** The King is expressive and charismatic; reactions should be developed incrementally. Approximately three to five common reactions is a potential starting scope, not an approved animation roster. Rewards should remain satisfying and readable at the controlled camera distance.

**[Recommendation]** Treat the opening sequence as anticipation → revelation → acquisition. Vary animation, sound, movement of rewards, recognition, collection and return to normal play according to the nature and importance of the discovery. A small cache needs quick feedback; a legendary hoard may justify a moment of exuberant celebration; a strange artifact might need quieter wonder. Avoid repetitive long unskippable celebrations, obscured combat, or excessive effects that hide outcomes. Candidate reactions: delight, pride, outrage, disappointment, wonder (not finalized).

**[Experimental]** Chest contents physically spill out, then are collected through proximity (current preferred candidate). Alternative delivery behaviors: immediate/direct grant, automatic attraction, or short-range attraction/physical proximity hybrid. Containers, creature rewards and natural deposits may ultimately reuse common delivery capabilities. Use equal reward values and comparable feedback to evaluate interaction variants; no variant has been selected.

P002 floating coins and provisional pouch are evidence-based starting points, not permanent art or architecture. A chest need not be randomized to be surprising; uncertainty of contents is distinct from randomness. Retain authored surprises and the possibility of variable contents as open design questions. No gambling system, color-coded rarity, random stat rolls or chest tier framework is approved.

## 14. Production, prototyping and evaluation

### 14.1 Scope and reusable capability boundaries

**[Recommendation]** Build the experience before generalizing the architecture. Preserve the ability to add later sources without rewriting reward collection. A chest, guarded cache, natural deposit, quest, creature or supernatural phenomenon may call a shared delivery capability; their discovery and access behaviors can remain distinct. This is a conceptual relationship, not an approved Godot design or API.

| Stage | Purpose | Candidate scope |
|---|---|---|
| Focused prototype | Answer a specific uncertainty | Chest interaction/feedback comparison or one small exploration space. |
| Minimum viable expression | Evaluate a recognizable experience | Authored path, clear optional detour, recognizable treasure, readable sound and collection response. |
| Production version | Deliver a coherent adventure | Integrated encounters, appropriate art/animation, save/ownership rules, tested pacing and accessibility. |
| Expanded version | Add proven variety | More sources, richer clues and creature behaviors, distinctive artifacts. |
| Dream version | Long-term creative possibilities | Cross-region legendary mysteries, unique boss hoards, extraordinary regions and deeper supernatural interactions. |

These stages are not a schedule, committed deliverable or current milestone scope. AI assistance may reduce some development effort but does not eliminate design iteration, integration, visual consistency, licensing review, accessibility or playtesting. No asset pipeline, pack or AI workflow is approved here. The small team can take ambitious creative bets selectively; low discoverability is not an automatic reason to cut content.

### 14.2 Candidate experiments — not authorized

**A. Layered authored discovery.** Question: Does a mix of visible, hidden, contextual and earned rewards make exploration appealing without becoming a collectathon? Use a compact continuous space and intentionally varied opportunities, not the retired three-way selection comparison. Observe detours, route understanding, missed-but-fair secrets, satisfaction and whether loose gold remains supplementary. Optional natural or guarded source only if available and useful to the question.

**B. Reward delivery / chest feel.** Question: Does opening and physically collecting rewards improve anticipation, acquisition satisfaction and clarity versus other delivery approaches? Compare direct grant with physical proximity and/or limited attraction; keep reward value, container and surrounding context constant where practical. Observe time-to-collect, missed currency, understanding of acquired value, interruption/friction, immediate satisfaction and preference. Physical proximity is a preferred test candidate, not the chosen final rule. P002 code may be reused if suitable.

**C. Clue and independent discovery.** Question: Do players find enough optional treasure without expecting every opportunity to be signposted? Mix guidance and unmarked discoveries in the layered area (can be integrated into A). Observe recognition of clues, unprompted exploration, false positives and whether players learned a transferable habit. Do not treat the already-approved mix as an A/B design choice.

**D. Folklore recognition (optional).** Question: Can an earlier optional tale make a later object find memorable? A small Golden Egg-inspired encounter or other candidate might compare exposure to a prior story while preserving the reward. Avoid building a storyteller system or special item effect merely to run this experiment.

**E. Temptation and safe return (optional).** Question: Does a visible additional fortune create voluntary push-versus-return decisions and rewarding successful homecoming? A small guarded or journey-pressure opportunity can test this without a unique boss. Existing extraction/failure assumptions must be stated for any test. Do not interpret seeking all gold as a failure by itself.

A–C are leading candidates for planning, not assigned identifiers or implementation approval. D–E may be combined with a coherent milestone or deferred. No experiment is mandatory; select according to learning value and dependency on the current combat/asset work. The user favors sufficiently experiential presentation to judge enjoyment, not only technical function. Exact asset scope remains unapproved.

### 14.3 Evaluation rubric and suggested evidence

| Question | Observe / ask | Warning sign |
|---|---|---|
| Is the world interesting? | Unprompted detours, discovery of optional paths, reasons for exploring. | Player follows only markers or visible coins. |
| Is treasure desirable? | Voluntary pursuit of optional rewards; remembered goals. | Gold is ignored or feels like chores/punishment. |
| Is collection satisfying and legible? | Recognition, quantity understanding, missed pickups, ratings, collection time. | Player cannot tell what was acquired or dislikes repeated interaction. |
| Is mystery engaging and fair? | Clue recall, independent discoveries, ability to explain route or connection. | Guesswork, invisible walls, frustrating exhaustive searches. |
| Do rewards feel meaningful? | Why the player valued the find, equipment interest, intended use. | Value reduced to repetitive coin counts or generic stat gains. |
| Does temptation create choice? | Reasons to push, leave, or revisit; different player approaches. | Universally optimal or compulsory choice; fear discourages all gold pursuit. |
| Does homecoming matter? | Desire to secure haul, recognition of settlement/purchase changes, replay desire. | Return feels like empty travel or unclear bookkeeping. |
| Does it feel like GoldKing? | Ask “Tell me about your most memorable discovery” and why. | Player describes only generic combat or pickups. |

**[Recommendation — draft test criteria]** For a scoped experiment, set measurable gates before playtesting (illustrative starting targets, not approved): most independent testers recognize and understand the main reward without assistance; a meaningful fraction voluntarily investigate optional areas; median satisfaction of at least 4/5 for the tested interaction; no recurring severe readability or traversal blocker; players can articulate why a discovery mattered. For rare hidden content, do not require every player to discover it: assess intended discoverability, perceived fairness after reveal, and creative value. Record actual counts, tester roles, conditions, ratings, qualitative explanations and confounds. Small samples are directional; avoid declaring a mechanic validated from one developer's preference. Compare equivalent conditions and revise goals with the actual prototype spec.

## 15. Decision register, open questions and reference leads

### 15.1 Already recorded (Decision Log 2026-11-28)

Layered Gold & Treasure Acquisition; Hidden Treasure & Knowledge-Based Discovery; Contextual Enemy and Natural Wealth; Reward Variety & Heroic Prosperity; Treasure-Driven Expedition Pacing; Treasure-Hunting Player Fantasy & Expressive Character Direction. These remain authoritative; the workshop elaborates rather than replaces them.

### 15.2 Newly approved directions (recorded 2026-12-01)

The complete entries are recorded in `GOLDKING_DECISION_LOG.md` (seven entries dated 2026-12-01). Consolidated grouping is editorial, not an assertion that every workshop idea was approved.

| Decision group | Approved scope |
|---|---|
| Layered & Regional Mystery | Layered baseline, regional variation, occasional deep mystery; accessible main adventure. |
| Iceberg of Discovery & Diverse Treasure Challenges | Optional hidden depths, varied kinds of effort and value; evaluate hidden content on merit, not reach alone; preserve flexibility as leading patterns develop. |
| Folklore-Inspired Treasure & World Identity | Coherent inspiration, allusion and reinterpretation from folklore, myth, fables and fantasy. |
| Mixed Treasure Persistence | Conceptual mix of permanent, renewable and emergent discoveries. |
| Foundational Midas Influence & Gold Powers | Midas's foundational role; meaningful golden-touch/gold-power and river-motif development; active/combat power is a preference, specifics open. |
| Ordinary & Extraordinary Wealth | Coexistence model; no new currency, inventory or definitive material rules. |
| Local Supernatural Consistency | Local rules and seven creative mythology principles. |

### 15.3 Status boundaries

**Strong Recommendations / working lenses:** seven-stage discovery lifecycle, four mysteries, clue families/intensity, discovery/experience scales, challenge/reward heuristic, modular composition, folklore ecology through authored content, qualitative prototype priorities, shared reward delivery only as a design relationship. Use as guidance, not hard rules or engineering authorization.

**Experimental Ideas:** all named archetypes and encounters, Golden Roots, mythological concepts, storyteller, boss-hoard structures, power expressions, pickaxe/light mining, specific Glimmer behaviors, special artifacts, chest spill/attraction, NPC specialties, exact character reactions, local region examples and future experiments. Preferred ideas remain experimental until separately approved and tested where appropriate.

**Open:** reward frequency and distribution ratios, values and economy, authored/randomized chest contents, collection physics/feedback, item and ownership persistence, extraction and failure rules, wealth danger, equipment/utility interactions, hidden-content accessibility/tracking, clue delivery, specific regions, supernatural origins/rules, golden touch and other gold-power details, boss design, asset pipeline, prototype scope and First Integrated Playable scope.

**Deferred:** dedicated puzzle mechanics, breakable scenery as rewards pending later testing, complex mining/refining/resource gathering, expanded crafting and large-scale rarity/random stat systems unless justified. No universal magic system, dynamic economy/ecology, procedural encounter generator, gambling mechanics, rarity framework, threat director, reputation meter or generic treasure architecture authorized. No change to rejected traditional city-builder maintenance, primary tile navigation or primary isolated-room format. Ordinary gold movement penalty remains superseded.

### 15.4 Creative references and research leads

The workshop discussed the following. These are compact design takeaways and source leads, not a new independently verified literature review. Consult original sources and the Research-to-Design Working Reference before relying on precise empirical claims. Avoid unnecessary Tunic spoilers if using play as research.

| Reference game | Design lens for GoldKing |
|---|---|
| Tunic | Controlled-camera secrets, hidden routes, knowledge as progression, finite world with hidden depth. |
| Sea of Thieves | Treasure as a physical prize; acquisition versus successful return; vault/hoard temptation. |
| Enter the Gungeon | Chest anticipation and meaningful equipment that changes gameplay; avoid meaningless breakables. |
| Ratchet & Clank | Reward feedback, collection pleasure, weapons and spending. |
| Jak and Daxter | Connected adventure spaces, layered rewards and personality. |
| Additional comparison leads: Spyro, Crash Bandicoot, Zelda, Hades, Shovel Knight | Exploration, pickup trails, environmental anticipation, reward pacing; no requirement to copy their systems. |

Research leads from the workshop: Andrew Shouldice's GDC presentation *TUNIC: This Was Here the Whole Time*; *Level Design Patterns That Invoke Curiosity-Driven Exploration* (2021); *How Does Juicy Game Feedback Motivate?* (2024; see existing research working reference). Their relevance is to curiosity, discovery and legible success-dependent feedback, not validation of GoldKing's seven-stage lifecycle or particular encounters. Bibliographic details and links should be verified before formal external citation; no new web research was undertaken for this consolidation.

Folklore and historical leads: Ovid's *Metamorphoses*, Book XI (Midas and Pactolus); Aesop's golden-egg fable; Greek Hesperides tradition; *Völsunga Saga* and Andvari/Fáfnir; Norse Draupnir; Irish hidden-treasure/leprechaun tales (National Folklore Collection); Japanese Uchide no Kozuchi and Daikoku traditions. Cultural wealth lenses discussed: ancient Egyptian associations of gold with divinity, Muisca ceremonial offerings and El Dorado accounts, Akan/Asante goldweights and craftsmanship. Research these traditions in context rather than conflating their beliefs or taking modern depictions as primary sources.

### 15.5 Handoff and next steps

**Completed (2026-12-01):** The initial treasure-design workshop and the review of this working reference are complete. This reference has been integrated into the repository, and the seven consolidated Approved Directions are recorded in the Decision Log (entries dated 2026-12-01).

**Next steps:**

1. Synchronize the updated documents with Project Sources after the documentation branch is successfully merged.
2. Treasure-focused prototype planning remains a future investigation, to be considered alongside First Integrated Playable planning and art/combat dependencies. It requires separate approval; no implementation starts without separate authorization.
3. Carry Midas-inspired gold powers, the river's narrative significance, boss-associated hoards, storyteller development and other unresolved concepts into their dedicated future investigations.
4. Reconsider design assumptions when playable evidence contradicts them. Preserve historical findings and update decision status transparently.

> Chats are the workshop. Project documents are the memory. Playable prototypes are the evidence.
