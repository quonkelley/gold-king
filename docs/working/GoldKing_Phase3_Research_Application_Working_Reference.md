# GoldKing — Research-to-Design Working Reference

**Version:** 0.1 · **Prepared:** 2026-11-18  
**Status:** **Working research reference / Strong Recommendations and Experimental Ideas only.** Not Established Canon, not Approved Direction, not an implementation specification.  
**Purpose:** Convert the three independently reviewed AI research reports and Phase 2 evidence checks into usable questions, design criteria, and bounded experiments for GoldKing.
**Status annotation (2026-11-27):** Research reference only, kept separate from authoritative decisions. It predates the 2026-11-22/23 narrative canon and the early-merchant Approved Direction; where it differs, `GOLDKING_CONTEXT.md` and `GOLDKING_DECISION_LOG.md` govern.

## 1. The governing distinction

GoldKing needs to create three overlapping forms of value:

1. **Pleasure of playing:** movement, combat, treasure collection, navigation, readable consequences, and mastery feel worthwhile *during* the action.
2. **Pleasure of progressing:** discovery, acquisitions, securing wealth, capability, settlement growth, relationships, and new possibilities make effort consequential.
3. **Pleasure of playing *GoldKing*:** the charismatic fallen king, enjoyable greed, myths and folklore, temptation, humor, responsibility, and value-versus-price create experiences that are identifiable with this game.

**Working north star (Strong Recommendation, not canon or marketing copy):** *Make becoming richer delightful, consequential, and occasionally dangerous, while letting the player enjoy the adventure of a flawed king who might grow worthy of the power he wants back.*

This is a design synthesis, not a universal scientific theory. No game needs to maximize all psychological motivations, and playing a lot does not, by itself, prove enjoyment.

### Six experience targets (working heuristics; not approved design pillars)

| Intended feeling | The player's question | Necessary design property |
|---|---|---|
| Control & mastery | “I love controlling this character.” | Intention translates into readable, reliable action; challenge permits learning |
| Gold desire | “I want that treasure.” | Accumulation has sensory pleasure, utility, visible presence, and emotional meaning |
| Curiosity | “What's over there?” | The world poses discoverable questions, not just scattered rewards |
| Temptation | “Is one more treasure worth the risk?” | Real, intelligible alternatives and consequences; successful greed remains possible |
| Homecoming & growth | “Look how far I've come.” | The settlement reflects accomplishment and produces future possibilities or attachment |
| GoldKing identity | “Only this game could give me that story.” | Myth, character, risk, treasure, and responsibility interact rather than merely coexist |

Treat these as experience *targets*, not a request for six systems or six competing KPI scores.

## 2. What the evidence actually allows us to say

### Research conclusions that survived comparison

- **Strong research foundation, limited prediction:** autonomy and competence contribute to subjective gameplay experience; they are not guaranteed predictors of playtime or retention. See Ryan, Rigby & Przybylski (2006); Tyack & Mekler (2024); Ballou et al. (2026 preprint).
- **Controlled evidence in a specific setting:** success-dependent and legible audiovisual feedback can outperform simple amplification; curiosity was an important predictor in Kao et al. (CHI 2024), but the result does not prove curiosity is universally the strongest motive or determine the right effects for GoldKing.
- **Strong documented practice:** developers of Dredge removed a low-value refueling transaction; Massive Monster designed the two loops of Cult of the Lamb to feed each other; Motion Twin adjusted Dead Cells after actual player behavior contradicted designer intent. These are instructive cases, not universal formulas.
- **Useful design heuristics, not validated laws:** coherent creative identity; nested loops; decisions that change the player's understanding; authored discovery; combinations of a few strong verbs; preserving control/legibility. They should generate testable hypotheses rather than automatically justify features.
- **Important research gap:** there is little direct evidence isolating which features make a specific game memorable over months or successful commercially. Avoid substituting playtime, sales, ratings, or next-day recall for one another.

### Source hierarchy for project facts

1. Quon/Jason's current direct instructions.
2. `GOLDKING_CONTEXT.md` for Established Canon.
3. `GOLDKING_DECISION_LOG.md` for decision status, then `GOLDKING_GAMEPLAY_FOUNDATION.md` for current design direction.
4. `GOLDKING_PROTOTYPE_LOG.md` for actual P001–P007 evidence, with developer reports separated from observation/measurement.
5. New recommendations and experiments in this reference.

These sources were consulted for this reference. They are *not changed* by it.

## 3. GoldKing reality check: approved, observed, unresolved

| Pillar | Project status | Evidence so far | What must not be inferred |
|---|---|---|---|
| Exiled, likable, proud, greedy Gold King; justified rebellion; redemption and responsibility | **Established Canon** | Narrative foundation | The King is not secretly evil; redemption does not mean ceasing to love gold; reclaiming the throne does not alone prove worthiness |
| 2.5D elevated controlled camera, 3D world and 2D primary characters | **Approved Direction** | P001 **Validated, Medium** for movement/readability in a small test area | Does not prove combat readability or a final animation pipeline |
| Continuous open-feeling exploration, coherent hybrid world | **Approved Direction** | P005 short branched area **Iterate** | No evidence that large zones or long travel loops work yet |
| Gold desirable and power-enhancing; higher wealth can attract external danger; no automatic ordinary-gold movement slowdown | **Approved Direction** | P003 showed positive short-run power/burden reactions; P004 showed a promising thief | Does not validate a scalable wealth-threat model or justify hidden rubber-banding |
| Floating pickups and proximity collection | **Prototype Assumptions** | P002 **Iterate**: recognizable and natural, satisfaction 3/5 | Does not settle final coin presentation, pouch, sound, or acquisition feel |
| Gold spill/theft | **Prototype Assumption** | P004 **Iterate**: one thief, loss capped at 1; avoidance enjoyable | Avoidance was not a failure; escalating danger is untested |
| Expedition + settlement complementary phases | **Approved Direction** | P005/P006 **Iterate**; P006 three testers reported promising integrated reward | Does not prove replay motivation, early-extraction decisions, or each individual reward element |
| Light primarily automated settlement; no city-builder chores | **Approved Direction** | P006 showed positive reception to visible hoard, merchant, purchase | P006 merchant, sword price, shop, and persistence are not production decisions |
| Opponent-focused combat | **Promising Experimental Result** | P007 **Iterate**: one developer strongly preferred target focus over movement facing | Multi-enemy targeting, hitbox accuracy, dodge, balance, and sustained combat enjoyment are open |
| Lose all unsecured wealth on failure | **Prototype Assumption** | **Not tested** | Neither all-or-nothing loss nor consolation progression is approved |
| Midas/gilding; relic synergies; exact weapons; dynamic encounters | **Open Questions / Experimental Ideas** | No validating tests | Do not present as current gameplay, canon, or necessary for the next milestone |
| Procedural generation | **Deferred** | No supporting requirement | Hand-authored first; variable micro-content is a recommendation, not approved generation |

**First Integrated Playable status (2026-11-17 decision):** planning is approved; its feature list, scope, architecture, budget, and implementation are **not** approved by that decision or by this reference.

## 4. The real gaps between concept and demonstrated enjoyment

### A. Action has a control baseline, not a proven combat identity

P001 movement was encouraging. P007's highest-confidence finding was about *intention*: independent retreat motion and aiming at an enemy conflict when facing follows movement. Opponent-derived facing helped one tester in one fight. P007 did not establish enjoyable combat over repeated fights, fairness, multiple-target intention, or whether minimal visual clarity fixes reported dodge/readability problems.

**Strong Recommendation:** diagnose intended target, attack direction, input timing, truthful hit area, enemy telegraph, and impact feedback separately enough to avoid mistaking one for another. Improve *minimum evaluable feel* rather than prematurely making production art.

### B. Gold is attractive, but delight and power need direct proof

P002 showed easy recognition and natural pickup, with only moderate satisfaction. P003 made increased striking power enjoyable in a controlled context, but no integrated ongoing power scaling has been validated. The emotional aim is not merely “+1 gold” or “danger +1”: the player should genuinely enjoy acquiring, keeping, displaying, spending, and succeeding with wealth.

**Strong Recommendation:** evaluate pickup feedback at different achievement sizes; visible carried wealth; an immediately perceptible power benefit; and whether players still want optional gold *after* they understand its consequences. The feedback literature suggests linking effects to meaningful success—not simply louder sounds or more screen shake.

### C. Exploration has geography but curiosity is not yet established

P005 included two explored branches. That supports basic navigation, not yet a sustained question-driven world. In authored spaces, a visible but unreachable treasure, an unusual creature behavior, a landmark, or a clue can give the player a reason to investigate beyond a waypoint or coin trail.

**Strong Recommendation:** test one legible curiosity cue and a satisfying answer, using an existing small authored zone. Do players pursue it without instruction? Can they explain what drew them?

### D. Temptation is reported; strategic weight is unresolved

P005 recorded temptation and consideration of the thief, but no early extraction. This does not prove a dominant full-clear strategy or prove the decision failed. The loss risk was small and limited; genuine expedition failure was absent.

**Strong Recommendation:** seek conditions where both leaving and continuing are credible, with understandable consequences. Measure explanations, choices under different exposure, and ongoing gold desirability. **Do not use early extraction alone as a pass/fail metric.** Equally valid outcomes include a player knowingly taking a large risk, skillfully succeeding, and feeling brilliant for doing so.

### E. The homecoming payoff was promising but not isolated

P005 securing had too little consequence. P006 combined treasury, merchant, sword purchase, and a functional reward: Quon preferred the loop, enjoyed hoard growth and even shrinking after spending. This does not identify which ingredient mattered, how strongly players wished to replay, or how spending influenced when they returned.

**Strong Recommendation:** preserve a visible, emotionally meaningful homecoming; explore a *small* change that makes the next journey enticing without requiring an entire settlement economy. Also allow some growth to mean safety, belonging, characters, and narrative progress rather than only power upgrades.

### F. GoldKing-specific personality, myth, and value are largely untested

Nothing in P001–P007 proves that players will love the King's personality, care about his redemption, or remember mythological encounters. A coherent premise is not the same as an emotionally compelling game.

**Experimental Ideas:** a few context-sensitive King reactions to treasure or loss; one mythic encounter that modifies an existing choice rather than adding an unrelated mechanic; one choice in which a treasure has a personal or communal meaning beyond its price. Never turn these into a binary greed-is-evil morality meter.

## 5. Prioritization: questions before features

These are **research-learning priorities**, not implementation authorizations or an approved FIP roadmap.

| Priority | Uncertainty to resolve | Smallest diagnostic experiment | Useful observations | False conclusion to avoid |
|---|---|---|---|---|
| **P0: control & readability** | Can the player intend and execute combat actions reliably against realistic threats? | Fixed encounter with target-choice comparison, truthful hit cues, and a restrained feedback variant | Mis-swings; retreat-attacks; unexpected hits; repeated voluntary fights; explanations | “Target lock is universally solved” or “effects fixed mechanics” |
| **P0: gold pleasure** | Does acquiring and carrying gold remain genuinely enjoyable? | One collection route with ordinary versus significant treasure; compare outcome-matched feedback; simple visible power change | Optional detours; spontaneous reactions; differentiation of small/big haul; desire to keep gold | “More particles equals fun” or “gold count equals motivation” |
| **P0: greed choice** | Is the return/continue tradeoff understood and worth considering? | Same compact expedition with a visible, adjustable consequence of wealth; clear voluntary retreat | Why players left, stayed, avoided or fought; desire for optional gold; fairness after loss | “No early return = failure” or “avoidance = exploit” |
| **P0: linked homecoming** | Does returning create a valued change and a next intention? | One conspicuous camp change and one credible new opportunity, using placeholders | Inspection of change; articulated next goal; voluntary redeparture | “Any reward improves replay” |
| **P1: curiosity** | Will players follow an environmental question without a marker? | One visible landmark/clue/secret/payoff | Unprompted detour and correct interpretation | “Every secret needs a new subsystem” |
| **P1: distinctiveness/character** | Does the player remember the King, myth, and consequences—not just standard combat? | One context-sensitive King reaction or mythic choice, then delayed recall | Unprompted mention, retellings, affinity, interpretation | “One funny line proves character attachment” |
| **P1: failure fairness** | Does the proposed unsecured-haul loss generate owned risk rather than resentment? | A bounded failure encounter with clear warning; compare loss/recovery variants only if needed | Attribution, retry, gold aversion, feeling of wasted time | “Failure must always grant upgrades” |
| **P2: sustained novelty** | Are expeditions still interesting after familiarity? | Repeated same-zone sessions with one controlled context variation | Skill change, new routes, fatigue, emerging strategy | “Three replays prove 30-hour depth” |

**P0** means high importance to understanding the core promise; it does **not** require creating four separate prototypes. The First Integrated Playable can test cohesion after essential interactions are intelligible. Isolated tests remain appropriate when confounding variables prevent diagnosis.

## 6. A small-team evaluation method

### Before play: define the question

For each meaningful uncertainty, write five lines:

1. **Question** being answered.
2. **Hypothesis** and why it matters.
3. **Expected evidence** if true.
4. **Evidence that would change our minds** if false.
5. **What is held constant** so the result is interpretable.

This extends GoldKing's existing Prototype Log method; it is not a second bureaucratic framework.

### During play: collect minimally sufficient evidence

- **Reliability:** use existing Godot regression tests for gold accounting, collision, state changes, deposits, invulnerability, and deterministic rules. Passing them does not establish enjoyment.
- **Behavior:** note which route players choose, when they look at optional treasure, what threats they avoid or pursue, when they extract, and whether they replay voluntarily. Use simple logs only when manual observation cannot answer the question efficiently.
- **Interpretation:** after an encounter, ask “What were you trying to do?”, “What did you think would happen?”, “Why did you leave/continue?”, “What do you want to do next?” Don't coach an explanation beforehand.
- **Feel testing:** A/B one meaningful variable where possible (e.g., targeting source; coherent success feedback), counterbalance order, and compare control accuracy separately from subjective satisfaction.
- **Memorability:** ask an optional next-day open question: “What moments do you still remember?” This is a useful exploratory signal, not a validated long-term-memory metric.

Fresh, target-audience players are particularly useful for onboarding, clarity, and expectations. Familiar developers remain useful for finding technical defects and comparing deliberate experimental variants. A handful of players can surface usability problems; it cannot provide a trustworthy population estimate of fun, retention, or market size. Record observations, quotes, results, and interpretations separately as the Prototype Log already recommends.

### A reusable playtest note

```text
Build / condition:
Design question:
Who played? Prior familiarity?:
Observed choices and outcomes:
Unexpected confusion / control misses:
Spontaneous remarks and affect:
What player said afterwards:
Alternative explanations:
What this supports / does not support:
Outcome: Validated / Iterate / Rejected / Inconclusive / Deferred
Confidence + limits:
Next smallest discriminating test:
```

### Minimum useful research scorecard

Do **not** aggregate to one “fun score.” Diagnose separately:

| Dimension | Ask | Red flags |
|---|---|---|
| Comprehension | Can a first-time player tell what happened? | Missed prompts, unexplained gold loss |
| Control | Did intended input yield intended attack/movement? | Wrong-facing attacks, ignored dodge, mismatched arcs |
| Intrinsic feel | Is the action pleasurable independent of long-run rewards? | Players endure combat only for loot |
| Desire | Does optional gold remain attractive when risk is known? | Routinely ignoring basic wealth to avoid punishment |
| Meaningful choice | Can players explain why they continued or returned? | One answer is obvious and uninteresting across situations |
| Discovery | Are there self-initiated investigations? | Players only follow coins or UI markers |
| Homecoming | Do players notice consequences and anticipate next possibilities? | Hub treated as an administrative menu |
| Learning / replay | Does behavior evolve over repeated attempts? | Autopilot, solved routes, no further questions |
| Identity / memory | What would they tell a friend about GoldKing? | Only generic genre description; no King/gold/myth moments |

## 7. A bounded learning brief for the First Integrated Playable

**Status: Strong Recommendation — evaluation brief only, not approved scope.** The 2026-11-17 Decision Log authorizes **planning**, not development. The active Creative Director process must decide what belongs in the milestone.

The core integrated question is:

> When the currently approved expedition/settlement structure is experienced with enough readable combat, desirable wealth, exploration, and homecoming consequence, does it form an enjoyable and recognizable GoldKing experience?

Useful subquestions:

- Can the player target, attack, and dodge intentionally while reading threats?
- Is optional treasure desirable before and after the danger it may attract?
- Does a small authored space contain at least one reason to explore from curiosity?
- Can the player explain why continuing or returning was worth considering—even if they chose to clear everything?
- Does the homecoming produce satisfaction and a credible new intention?
- Do players remember the King and the game's distinct themes, or just its standard action mechanics?

**A successful integration test is not proof of a finished design.** A poor result should trigger diagnosis, not reflexive system expansion. Avoid bundling an entire weapon roster, crafting, procedural generation, permanent economy, multiple biomes, gilding powers, city-builder tasks, or a full dialogue system merely to look complete.

## 8. Decisions and temptations to resist

- **Do not confuse more risk with more fun.** Gold must still feel powerful and wonderful to own. A player should sometimes risk everything and win brilliantly.
- **Do not invisibly counter-scale every enemy with wealth.** If danger automatically cancels power, the fantasy of getting stronger can evaporate. Threat should generally be legible, and alternative responses should remain meaningful where intended.
- **Do not label avoidance a failure.** P004 avoidance was enjoyable. Test when bypassing challenge enhances agency versus trivializes the encounter.
- **Do not diagnose from one rating.** P007 dodge/readability 2/5 requires controls, timings, hit cues, and presentation to be separated through testing.
- **Do not require early extraction.** P005's complete run doesn't establish dominance. Evaluate choice quality and behavior under varied conditions.
- **Do not force a reward on every action.** Intrinsic action quality, exploration curiosity, narrative appreciation, and rest are legitimate forms of value.
- **Do not make every settlement improvement a combat upgrade.** Belonging, character, status, story and visual growth can matter independently.
- **Do not turn folklore into reskins or an obligation to build a mechanic for every legend.** Use the strongest mythic ideas to enrich existing verbs and decisions when feasible.
- **Do not equate increasing playtime with increasing enjoyment.** Reported enjoyment, observed voluntary play, and memory are distinct measurements.
- **Do not advance an Experimental Idea to Approved Direction simply because three AI reports mentioned it.** Ask what a prototype would teach us that matters.

## 9. Research questions worth revisiting later

- How does the player experience *wealth as power*, not just as a threat trigger? Could its visual and tactical expression be much richer than a number?
- How do cautious explorers, dedicated combat players, and completionists experience the same temptation and failure rules differently?
- Which return moments make players feel attached to the settlement and its people rather than merely owning a balance?
- Can the King be proud, ridiculous and lovable in regular play without becoming a joke character or losing the seriousness of his responsibility?
- When does a unique, authored folklore moment justify its cost even if it cannot be replayed?
- At what point does gold become abundant enough that collecting more stops feeling valuable? This is a later economy question; paper models can expose risks, but cannot set final prices.
- What makes the twelfth expedition worth playing after the third? Neither P001–P007 nor the literature establishes this yet.

## 10. Key source trail

### GoldKing project authority

- `GOLDKING_CONTEXT.md` — Established Canon and themes.
- `GOLDKING_DECISION_LOG.md` — Approved/Deferred/Rejected status, particularly 2026-11-14 wealth-driven external danger and 2026-11-17 planning transition.
- `GOLDKING_GAMEPLAY_FOUNDATION.md` — Approved 2.5D, world, settlement, loot and expedition directions; combat remains exploratory.
  - **Status clarification (2026-12-02):** Since this reference was originally prepared, Expressive Adventure Combat was approved on November 27, followed by five additional high-level combat directions consolidated on December 2. See Gameplay Foundation §9, the corresponding Decision Log entries, and the Combat Controls & Interaction Model working reference (`GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md`). Specific combat mechanics, experimental configurations, implementation and First Integrated Playable scope remain unresolved or unapproved.
- `GOLDKING_PROTOTYPE_LOG.md` — P001–P007 actual setups, tester reports, qualifications, and conclusions.

### Report inputs, individually reviewed before comparison

- `../research/GoldKing_Deep_Research_The_Science_and_art_of_making_great_games_ChatGPT.md`
- `../research/GoldKing_Deep_Research_Game_Design_Research_Gemini.md`
- `../research/GoldKing_Deep_Research_What_makes_games_great_Claude.md`

### Select underlying external sources, not “three votes”

- Kao et al. (2024), *How Does Juicy Game Feedback Motivate?* CHI — https://spiral.imperial.ac.uk/entities/publication/253c32f5-d124-4a23-88b5-9aaaf114608d
- Tyack & Mekler (2024), *Self-Determination Theory and HCI Games Research* — https://arxiv.org/abs/2405.12639
- Ballou et al. (2026), *All BANG, Little Buck* (preprint) — https://nickballou.com/publication/2026-ballou-et-al-all-bang/
- Black Salt Games, *Dredge* development interview — https://www.gamedeveloper.com/design/trawling-in-the-deep-how-black-salt-games-made-spooky-fishing-rpg-i-dredge-i-
- Hunicke, LeBlanc, Zubek, MDA framework — https://users.cs.northwestern.edu/~hunicke/pubs/MDA.pdf
- Daniel Cook, *Loops and Arcs* (practitioner framework) — https://lostgarden.com/2012/04/30/loops-and-arcs/

---

**Boundary:** This reference records research-driven interpretations and options. It does not update canonical documents, prescribe a feature specification, authorize implementation, or change any existing decision status. New priorities and designs should be evaluated by Quon/Jason in the appropriate GoldKing decision-making conversation and then tested in play.
