# Make Greed a Decision Players Feel

Players fall in love with games that make them feel competent, curious, and in control, and that give their effort clear, readable consequences. The strongest controlled evidence available says three things. Felt competence and intuitive control predict wanting to keep playing. Curiosity driven by uncertain outcomes predicts enjoyment and voluntary playtime better than spectacle does. Feedback works when it is tied to success, not when it is simply louder. Successful indies get depth from a few simple, readable pieces that combine, and from two loops that visibly feed each other, not from content volume. For GoldKing this sorts the work into an order. The approved core already has the right shape: desirable gold, wealth that attracts danger, and a light settlement that reflects the expedition. What the prototypes have not yet shown is the thing that would make it distinctive, a push-or-return decision that players feel. In P005 the one tester collected every coin before extracting, and the thief could take at most 1 of 25 coins. Nearly all evidence so far comes from one developer testing his own builds, and the belief that P007's low dodge and readability scores are "just placeholder presentation" has not been tested. The highest-value next steps are cheap. Put fresh players in front of the build and watch what they do. Make the greed decision real and legible. Diagnose combat feel one layer at a time before redesigning or polishing it. Make sure the settlement changes what the next expedition is, not only what the treasury shows.

---

## How to read this report

**GoldKing status vocabulary.** The report follows the team's labels exactly. *Established Canon*, *Approved Direction*, *Prototype Assumption*, *Deferred* and *Rejected* describe the project's current state as recorded in `GOLDKING_CONTEXT.md`, `GOLDKING_DECISION_LOG.md`, `GOLDKING_GAMEPLAY_FOUNDATION.md` and `GOLDKING_PROTOTYPE_LOG.md`. Every new proposal here is labelled **Strong Recommendation**, **Experimental Idea** or **Open Question**. Nothing in this report is approved, and nothing changes canon.

**Evidence labels.** Significant findings carry one of the brief's five labels:

| Label | Meaning |
|---|---|
| **[RSP]** Research-supported principle | Backed by credible research or repeated empirical findings |
| **[DIP]** Documented industry practice | Supported by developer experience, talks or postmortems |
| **[GSO]** Game-specific observation | Shown by an identifiable game or case study |
| **[II]** Informed interpretation | A plausible explanation that has not been directly established |
| **[EH]** Experimental hypothesis | Worth testing, not yet validated |

**Source honesty.** Several well-known game mechanics are described from general knowledge rather than from a source checked during this research: Hades' Mirror, Hollow Knight's shade, Dead Cells' cursed chests, Stardew Valley's Joja route, and Dave the Diver's oxygen and weight limits. Where they appear they are marked *(not verified in this research)*, and no argument depends on them alone. No retention figures, percentage contributions, or formulas for success are given, because no credible source supplies them. Most game-feel knowledge is practitioner lore. Even the academic survey of the field draws mainly on blogs and talks ([Pichlmair & Johansen](https://ar5iv.arxiv.org/html/2011.09201)).

**Correction to the brief.** The FDG 2013 paper "Dark Patterns in the Design of Games" is by **Zagal, Björk & Lewis**, not Zagal, Björk & Lindley ([Deceptive Patterns summary](https://deceptive.design/articles/dark-patterns-in-the-design-of-games); [Chalmers record](https://research.chalmers.se/en/publication/177148)).

**A correction to the condensed summary of P005.** The project's prototype log records more than "no tension." In P005 the player felt tempted to keep going, and the thief did affect his thinking about when to return. He still collected everything before extracting. The decision was felt, but in this test it never produced a different action. That is a more precise, and more fixable, problem than having no tension at all.

---

## A. Executive summary

The ten insights below are the ones most likely to change what the team builds or tests next.

| # | Insight | Evidence | What it means for GoldKing |
|---|---|---|---|
| 1 | **Felt competence and intuitive control predict wanting to continue.** In lab studies, competence predicted players actually choosing to keep playing, and intuitive controls drove motivation through competence ([Ryan, Rigby & Przybylski 2006](https://www.rochester.edu/warner/lida/wp-content/uploads/2022/11/02bfe513dd59366750000000.pdf)). | [RSP], with real limits (short sessions, undergraduate samples) | P007's biggest gain came from fixing *control* (target focus), not from content or art. Protect that lesson. |
| 2 | **Curiosity, not spectacle, is the strongest driver.** In a pre-registered experiment with 1,699 players, curiosity was the strongest predictor of enjoyment and the only predictor of free-choice playtime. Success-dependent feedback raised motivation; pure amplification *reduced* it ([Kao et al., CHI 2024](https://spiral.imperial.ac.uk/entities/publication/253c32f5-d124-4a23-88b5-9aaaf114608d)). | [RSP] | Make gold feedback scale with what the player achieved, not uniformly louder. Partially revealed treasure is a cheap curiosity engine. |
| 3 | **A push-your-luck loop fails when the safe option dominates.** Players "optimize the fun out" when a safe strategy exists. Dead Cells' designers saw this with ranged weapons and had to change the rules ([Game Developer](https://gamedeveloper.com/design/how-watching-people-play-i-dead-cells-i-incorrectly-influenced-its-designers)). | [GSO] | P005's full-clear-then-extract pattern is that failure in its earliest form. Approved wealth-driven external danger is the right lever. It needs teeth and legibility. |
| 4 | **Two-phase games work only when each phase feeds the other, in both directions.** Cult of the Lamb's co-founder: the game "only works when both sides of the game feed into the other" ([Unity](https://unity.com/blog/games/recipe-behind-smash-hit-cult-of-the-lamb)). | [DIP] | Expedition → settlement is the easy half, and P006 began it. Settlement → expedition is usually the missing half. |
| 5 | **Depth on a small budget comes from a few simple pieces that combine.** Balatro's solo developer: effects "need to do things that are relatively simple, and that kind of breeds this elegant strategy" ([Game Informer](https://www.gameinformer.com/interview/2024/03/21/balatro-was-almost-called-joker-poker-and-other-details-from-its-creator)). | [DIP] | Cap enemy count and invest in interactions (gold × threat × terrain), not bespoke encounters. |
| 6 | **Failure must leave something behind.** Hades' explicit goal was "to take the pain out of dying"; players must "feel the time you spent wasn't a waste" ([Game Developer](https://gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)). | [DIP] | The untested Prototype Assumption "lose all unsecured gold on failure" should be paired with something gained, such as knowledge, reaction, or story. |
| 7 | **Polish amplifies a clear mechanic but rarely rescues an unclear one.** Medium and high juice beat none and extreme ([Kao 2020 via Improbable Research](https://improbable.com/2020/06/01/the-effects-of-juiciness-in-an-action-rpg-new-study/)). Low-rated "impact feel" correlates with missing hitstop and audiovisual mismatch, which are timing problems rather than art quality ([Lin et al. 2022](https://arxiv.org/pdf/2208.06155)). | [RSP] (Lin et al. is correlational) | "It's just placeholder" is a hypothesis. Test it in under a day before building on it. |
| 8 | **Fresh players find what developers cannot.** About five users find most usability problems, and several small rounds beat one large one ([Nielsen Norman Group](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)). Valve weights what players *do* over what they *say* ([Valve GDC 2009](https://cdn.fastly.steamstatic.com/apps/valve/2009/GDC2009_ValvesApproachToPlaytesting.pdf)). | [RSP]/[DIP] | P006's usability confusion appeared only with outside testers. The single-tester evidence base is GoldKing's largest methodological weakness. |
| 9 | **Distinctiveness usually comes from recombination around one explainable fantasy, not from new mechanics.** Cult of the Lamb spent about nine months finding "a player fantasy we could explain easily" ([Unity](https://unity.com/blog/games/recipe-behind-smash-hit-cult-of-the-lamb)). | [DIP] + [II] | GoldKing already has a one-line fantasy. Use it as the filter that cuts features. |
| 10 | **Two-loop games tend to stall in the middle hours.** Dave the Diver's director regrets his late-game pacing: "keeping someone entertained for more than five hours is incredibly difficult" ([Automaton](https://automaton-media.com/en/interviews/dave-the-divers-developers-arent-indie-but-making-a-small-scale-game-under-a-corporation-came-with-its-own-set-of-challenges-we-talk-to-mintrocket/)). | [GSO] | Plan escalation for hours 5–15 (new temptations and threats per region) before building more of the same expedition. |

The candid summary is this. GoldKing's direction is well aligned with the evidence, and its process (one question per prototype, decision logs, outcome labels) is better than most teams'. Its evidence base is thin. Movement (P001) is validated at Medium confidence. Every system that makes GoldKing *GoldKing* rests on one developer's self-reported ratings: greed tension, combat enjoyment, gold satisfaction, and settlement replay pull. Those ratings are rarely backed by recorded behaviour, and Output lines were mostly not captured.

---

## B. The psychology of enjoyment

### No single theory explains fun, but competence and control come closest

**Self-Determination Theory (SDT)** is the best-replicated framework in player psychology. In four studies, Ryan, Rigby & Przybylski found that in-game autonomy and competence predicted enjoyment and preference for future play. Competence also predicted *actually choosing* to keep playing over an alternative. In the *Ocarina of Time* condition, intuitive controls predicted motivation, and the effect ran through competence ([Ryan et al. 2006](https://www.rochester.edu/warner/lida/wp-content/uploads/2022/11/02bfe513dd59366750000000.pdf)) [RSP]. The authors list their own limitations: assigned rather than chosen games, mostly undergraduates with gender imbalance, new and partly unreliable scales, and short-term outcomes only. A review of **259 games papers** found SDT mostly used descriptively. Its causal claims are largely untested. Its main instrument, PENS, is proprietary and its validation was never published. Only four papers address *need frustration* (feeling incompetent, controlled or pressured), even though in wider SDT research frustration predicts ill-being better than satisfaction predicts well-being ([Tyack & Mekler](https://arxiv.org/html/2405.12639v1)) [RSP — critique].

The practical reading is that SDT is a good *diagnostic vocabulary*, not a recipe. Its most useful diagnostic for GoldKing is the neglected one, frustration [II]. P006's "where do I depart?" and "where's my sword?" are competence-frustration events. P007's "retreating turns the King away" is an autonomy-frustration event: the game did something the player did not intend. The P007 result fits SDT well. Changing only the source of facing, with mechanics and art held constant, produced a strong preference and a report of "much more in control" [GSO, one developer tester].

**Flow** (Csikszentmihalyi) frames enjoyment as absorption when challenge matches skill, goals are clear, and feedback is immediate. Game adaptations such as GameFlow are heuristic, expert-review tools, not validated psychological models ([GameFlow](https://dl.acm.org/doi/10.1145/1077246.1077253)) [DIP]. A 2025 systematic review of 23 adaptive-difficulty studies found promising but small-sample (typically 20–40 participants), heterogeneous results that could not be pooled ([Lopes, Fachada & Fonseca](https://arxiv.org/html/2505.01351v2)) [RSP — limited]. Jenova Chen's alternative is player-chosen challenge: let players adjust difficulty through their own choices rather than an invisible algorithm ([Chen 2007](https://dl.acm.org/doi/10.1145/1232743.1232769)). It suits a two-person team better [II]. GoldKing already has a natural version, since how much gold you carry and how deep you push *is* a difficulty choice [EH]. Flow is also the wrong lens for much of what GoldKing wants. Exploration lulls, settlement downtime and moments of loss are valuable without being flow states [II].

### Players differ along dimensions, not types

MDA describes designers building Mechanics, which produce Dynamics, which produce player Aesthetics. Designers and players see that chain from opposite ends ([Hunicke, LeBlanc & Zubek](https://users.cs.northwestern.edu/~hunicke/MDA.pdf)). LeBlanc's eight kinds of fun are Sensation, Fantasy, Narrative, Challenge, Fellowship, Discovery, Expression and Submission. Lazzaro's Hard Fun / Easy Fun split comes from commercial observational research and is not peer-reviewed ([XEODesign](https://killscreen.com/content/files/xeodesign_whyweplaygames.pdf)). Koster's argument that "fun is learning" predicts that a game becomes boring once it is fully mastered ([theoryoffun.com](https://www.theoryoffun.com/)). All of these are useful lenses and none is empirically validated [DIP]. Bartle's four player types came from observing MUD communities and were never an empirically derived inventory ([Bartle](https://mud.co.uk/richard/hcds.htm)). The models that do have empirical grounding, Yee's factor analysis and Quantic Foundry's 12-motivation model built from 30,000+ respondents, describe *dimensions* a player can score high or low on at the same time ([Quantic Foundry](https://quanticfoundry.com/2015/07/20/how-we-developed-the-gamer-motivation-profile-v2/)) [RSP — limited: self-selected, self-report, company-published].

For GoldKing, think of the audience as people high on several dimensions at once: Discovery, Power, Completion, Fantasy and some Challenge. Do not design separate content for "explorers" and "fighters" [II]. Koster's account also explains a current GoldKing risk. Gold pickup is already fully learned (P002 recognition 5/5), so the pickup itself can no longer carry the fun. Gold's appeal has to come from *context*: risk, choice and spectacle [II].

### Curiosity and uncertainty are the most underrated levers

Loewenstein's information-gap theory holds that curiosity rises when attention is drawn to a small, salient gap between what we know and what we want to know ([Loewenstein 1994](https://doi.org/10.1037/0033-2909.116.1.75)) [RSP]. Costikyan argues that uncertainty from many sources is central to games: performance, hidden information, randomness, narrative anticipation ([Costikyan](https://mitpress.mit.edu/9780262546652/uncertainty-in-games/)) [DIP]. The 2024 Kao et al. experiment gives this real weight. Curiosity outpredicted competence for enjoyment and was the *only* predictor of how long people chose to keep playing. The authors propose that uncertain success drives it ([Kao et al.](https://spiral.imperial.ac.uk/entities/publication/253c32f5-d124-4a23-88b5-9aaaf114608d)) [RSP]. Dopamine research supports a general anticipation and prediction-error account ([Schultz, Dayan & Montague 1997](https://doi.org/10.1126/science.275.5306.1593)). Popular "dopamine hit" design talk oversimplifies it, though, and the same mechanism underlies both healthy anticipation and gambling-like schedules [II].

**GoldKing implication [II/EH].** Treasure is an information-gap engine that the 2.5D camera can serve cheaply: a glint behind a breakable wall, a relic visible on an unreachable ledge, a locked vault in a ruin. The push-or-return choice is outcome uncertainty, and P005 showed it is not yet strong enough to change behaviour.

### Discomfort and failure can be valued, if the player owns them

In a study of 121 players' emotionally moving experiences, most players valued negative emotions such as sadness, often arising from loss and attachment to characters ([Bopp, Mekler & Opwis, CHI 2016](https://edoc.unibas.ch/43791)) [RSP]. Media research separates hedonic *enjoyment* from eudaimonic *appreciation*: being moved or provoked to reflect ([Oliver & Bartsch 2010](https://doi.org/10.1111/j.1468-2958.2009.01368.x)). Juul's "paradox of failure" holds that failure motivates when it exposes an inadequacy the player can fix, and is resented when it feels caused by the game ([Juul, *The Art of Failure*](https://mitpress.mit.edu/9780262529952/the-art-of-failure/)) [DIP]. Losses that are not signposted feel unfair, and loss aversion makes the threatened loss of an option more salient than an equal gain ([Cleary, Game Developer](https://www.gamedeveloper.com/design/analysis-option-availability-and-loss-aversion-in-game-design)) [RSP, secondary source].

For GoldKing, the Gold King's arc (exile, loss, the impossibility of "enough") is fertile ground for *appreciation* moments that need not be "fun" [II]. The Prototype Assumption of losing all unsecured gold on failure is a direct test of Juul's distinction. It works only if players say "I got greedy," not "that was cheap." P004's 5/5 fairness and clarity scores for a small, visible theft are encouraging, but they come from one developer, one encounter, and a loss capped at a single coin [GSO].

### Agency means intention matching outcome

Murray defines agency as "the satisfying power to take meaningful action and see the results of our decisions and choices" (*Hamlet on the Holodeck*, 1997). Wardrip-Fruin and colleagues reframe it as player intentions, shaped by the fiction, matching what the system can respond to ([Agency Reconsidered, DiGRA 2009](https://dl.digra.org/index.php/dl/article/view/436)) [II; URL not re-verified]. Sid Meier's "a game is a series of interesting decisions" is a useful heuristic, not a tested law ([Game Developer](https://www.gamedeveloper.com/design/gdc-2012-sid-meier-on-how-to-see-games-as-sets-of-interesting-decisions)) [DIP]. This framing explains why mechanically simple games can be deeply enjoyable. Enjoyment tracks felt competence, intuitive control, learnable depth and clear feedback, not system count. Simplicity is not the enemy. Shallowness (nothing left to learn) and noise (complexity that creates no new decisions) are [II].

### The ethical line: support valued play, don't exploit time or money

A meta-analysis of 128 experiments found that expected, tangible, task-contingent rewards undermined free-choice intrinsic motivation, while positive verbal feedback enhanced it ([Deci, Koestner & Ryan 1999](https://doi.org/10.1037/0033-2909.125.6.627)) [RSP]. Evidence that ordinary in-game rewards do this is weak. In one gamification experiment, points, leaderboards and levels increased the quantity of performance without changing intrinsic motivation ([Mekler et al. 2017](https://doi.org/10.1016/j.chb.2015.08.048)) [RSP]. The clearer line is drawn by Zagal, Björk & Lewis's *dark patterns*: temporal patterns (grinding, playing by appointment), monetary patterns (pay to skip) and social-capital patterns ([summary](https://deceptive.design/articles/dark-patterns-in-the-design-of-games)) [DIP]. Gambling-like paid randomness also shows a replicated link: loot-box spending correlates with problem gambling at r = 0.26 and with excessive gaming at r = 0.25, a correlation and not proof of causation ([Garea et al. 2023](https://figshare.utas.edu.au/articles/journal_contribution/Meta-analysis_of_the_relationship_between_problem_gambling_excessive_gaming_and_loot_box_spending/22996898)) [RSP]. At scale, a six-week telemetry study of roughly 39,000 players found "little to no evidence for a causal connection between gameplay and well-being," and that motivations play a role ([Oxford Internet Institute](https://www.oii.ox.ac.uk/major-new-study-finds-little-evidence-for-causal-connection-between-well-being-and-video-game-playing/)) [RSP].

GoldKing is a premium, single-player game *about* greed. That gives it an unusual opportunity: **temptation as content rather than as a retention trick** [II]. A working line for the team is that healthy design lets the player stop at any time without a loss they did not choose. Rewards should make the next session more *interesting* (new options, places, story), not just bigger. Variable treasure is not a dark pattern in itself. It becomes one when attached to money or time-gated obligation, and GoldKing has neither [II].

---

## C. What separates great games from mediocre ones

### The recurring qualities are real, but they are mostly practitioner consensus

Design literature converges on a recognizable set of qualities: responsive control, legible feedback, meaningful uncertain outcomes, appropriate challenge, and a clear fantasy. Controlled research supports only part of that list, and only conditionally. The best-supported item is that feedback works when the link between action and outcome is clear and success is graded ([Kao et al. 2024](https://spiral.imperial.ac.uk/entities/publication/253c32f5-d124-4a23-88b5-9aaaf114608d)). No large study validates a full "qualities of great games" checklist against outcomes [RSP gap].

### Games fail through five repeatable mechanisms

The struggled-games evidence gives five recurring mechanisms. Each one is detectable early by watching players.

**1. A path of least resistance bypasses the intended experience.** Diablo III's former director said the auction houses "really hurt the game." Over 50 percent of players used them, far more than Blizzard expected, and trading for gold overshadowed killing monsters for loot ([PC Gamer](https://pcgamer.com/diablo-3-auction-house-jay-wilson)) [GSO]. In Dead Cells, players camped with unlimited-ammo ranged weapons instead of engaging. Bénard: "It's difficult to get rid of the idea of the way we want it to be played" ([Game Developer](https://gamedeveloper.com/design/how-watching-people-play-i-dead-cells-i-incorrectly-influenced-its-designers)) [GSO]. For GoldKing, P004 (avoiding the thief was the natural response) and P005 (full clear, then extract) are early signs of the same mechanism [II].

**2. Two loops compete instead of feeding each other.** Moonlighter was well received overall, but one critical review found "both aspects of the game feel shallow," with combat reduced to "mashing the attack buttons" ([Windows Central](https://www.windowscentral.com/moonlighters-pc-review-fun-lacks-magic-touch)) [GSO, one review]. A low-authority but specific critique of Cult of the Lamb argues that home-base problems force players to "return home instead of continuing onwards," and that late-game income trivializes purchases ([Indiecator](https://indiecator.org/2022/09/08/cult-of-the-lamb-is-good-but/)) [GSO, weak source].

**3. Scale stands in for density.** Starfield's developers said some planets are "empty by design." Many players experienced that as unrewarding exploration ([GamesRadar+](https://www.gamesradar.com/starfield-dev-says-some-of-the-space-rpgs-planets-are-empty-by-design-but-thats-not-boring)) [GSO]. No Man's Sky's recovery added structure and purposeful activities rather than more planets ([Push Square](https://www.pushsquare.com/news/2018/07/no_mans_sky_creator_sean_murray_finally_addresses_games_vitriolic_reception)) [GSO]. Sea of Thieves launched with a fun emergent core but "a lack of content and ways to make progress." Its fix was authored goals (Tall Tales) and factions, not a change to the core risk ([Kotaku](https://kotaku.com/sea-of-thieves-producer-outlines-a-promising-year-two-p-1833950231)) [GSO].

**4. The core is defined too late.** Anthem "failed to ever really take shape until much later," with full production only in the final ~18 months ([Push Square](https://pushsquare.com/news/2019/04/anthems_development_plagued_by_bad_management_technical_issues_and_unacceptable_working_conditions_says_new_report)) [GSO]. Redfall's staff were frustrated by management's "frequently shifting references to other games" ([Thurrott, summarizing Bloomberg](https://www.thurrott.com/games/283948/why-xbox-exclusive-redfall-had-a-disastrous-launch)) [GSO]. A two-person team is less exposed to drift between departments. It is still exposed to drift over time, as each new inspiration quietly moves the target [II].

**5. Polish comes before fun.** Naoki Yoshida said Final Fantasy XIV 1.0's team had an "unhealthy obsession" with graphical fidelity. The relaunch rebuilt the game around fun-first design and "a significant amount of alpha and beta testing" ([Engadget](https://www.engadget.com/2014-03-20-gdc-2014-final-fantasy-xivs-naoki-yoshida-explains-what-tanked.html); [Game Developer](https://www.gamedeveloper.com/business/understanding-the-successful-relaunch-of-i-final-fantasy-xiv-i-)) [GSO].

Industry-wide postmortem analysis supports this picture. Across **200 Gamasutra postmortems and 927 coded problems**, "unclear design vision" and "lack of fun" were frequent design problems. Scope problems rose over the past decade, and root causes were mostly about people and management rather than technology. The top root cause was insufficient workforce ([Politowski et al.](https://www.arxiv.org/pdf/2009.02440)) [RSP]. Postmortems are self-reported and come mostly from teams that shipped, so they probably *under*-count the scope problems that kill small projects [II].

### Frustration versus challenge is a question of calibration

One critic argued that Dark Souls weighted soul-loss risk too heavily against the reward, making it feel "cheap and frustrating" ([Bycer, Game Developer](https://www.gamedeveloper.com/design/cutting-through-the-fog-of-dark-souls-part-one-)). For a widely acclaimed game, that is a contested view, and that is the point [GSO, one critic]. The same mechanism (carried currency at risk) reads as tension or as cheapness depending on the risk/reward ratio, how readable the loss is, and who is playing. Darkest Dungeon's own director accepted the trade-off: "Not everybody's going to be entertained by that" ([Game Developer](https://gamedeveloper.com/business/-i-darkest-dungeon-i-designing-for-despair-and-kicking-you-when-you-re-down)) [DIP].

### Quality, popularity, sales and enjoyment are different targets

Review scores and sales are only loosely related. In estimated Steam data, games scoring 80 on Metacritic ranged from ~56k to ~375k sales between the 25th and 75th percentiles. Median sales did rise with score, and counter-examples run both ways ([Engadget on Ars Technica's Steam Gauge](https://www.engadget.com/2014-04-23-report-picks-apart-relationship-between-metacritic-and-steam-sal.html)) [RSP, estimate-based]. An older PS2 study found ratings explained about 15.8% of the variance in unit sales ([Game Developer](https://www.gamedeveloper.com/game-platforms/survey-game-score-to-sale-theory-again-disproven)) [RSP, dated]. Okami won acclaim and sold "a little over 200,000" in its first year ([Gamepressure](https://www.gamepressure.com/editorials/great-games-that-sold-poorly-at-least-at-first/okami/z3586)) [GSO]. A two-person team controls enjoyment and distinctiveness far more than it controls reach. Those two are the factors that drive word of mouth, so optimize for them [II].

---

## D. Mechanics, loops, story, and presentation

### There are no percentages, only interactions and genre dependence

No credible source assigns relative weights to mechanics, story, graphics or audio, and none are invented here. What the evidence supports is an ordering of *dependence*. Swink defines game feel as "real-time control of virtual objects in a simulated space, with interactions emphasised by polish," and places polish after control and context. Latency makes a game feel sluggish regardless of how it looks ([Wikipedia: Game feel](https://en.wikipedia.org/wiki/Game_feel)) [DIP]. Pichlmair & Johansen's survey splits game-feel design into three levers ([survey](https://ar5iv.arxiv.org/html/2011.09201)) [RSP]:

- **Physicality**, polished by *tuning* parameters.
- **Amplification**, polished by *juicing*.
- **Support**, polished by *streamlining*: acting on the player's intent.

### Presentation follows an inverted U, and it must be tied to success

Kao's 2020 action-RPG study varied only audiovisual effects. Medium and High juiciness outperformed both None and Extreme "across all measures" ([Improbable Research summary](https://improbable.com/2020/06/01/the-effects-of-juiciness-in-an-action-rpg-new-study/)) [RSP; sample size not verified]. The 2024 follow-up separated the ingredients. Feedback that depended on success raised competence, curiosity and effectance, while amplification on its own *reduced* them, possibly by weakening the sense of agency ([Kao et al. 2024](https://spiral.imperial.ac.uk/entities/publication/253c32f5-d124-4a23-88b5-9aaaf114608d)) [RSP]. Hicks and colleagues define juiciness as the "coherent design of game mechanics and visuals," with "nuanced" effects that depend on context ([DiGRA 2018](https://dl.digra.org/index.php/dl/article/view/936)) [RSP]. In an analysis of 281,720 Steam comments on 96 fighting-tagged games, the top-rated games for "impact feel" shared hitstop, coherent sound and dedicated camera control. Low-rated games lacking hitstop were called "soft and powerless" ([Lin et al. 2022](https://arxiv.org/pdf/2208.06155)) [RSP, observational; Chinese-language comments only].

The answers to the brief's questions follow from this.

**Can polish hide weak mechanics?** Only briefly. Polish amplifies a link between action and outcome that already exists. It cannot create one [II, grounded in the studies above].

**Can exceptional mechanics carry weak presentation?** Yes, but the successful examples have *cheap but coherent* presentation, not none. Balatro's escalating score sounds and Vampire Survivors' screen saturation are tightly tied to outcomes [II].

**Can story carry simple gameplay?** Usually only when the mechanics are shaped by the story. Undertale's mercy system, Disco Elysium's skill checks and Papers, Please's document checking each carry their theme through a verb [II].

**What matters most by genre?** Action games depend most on responsiveness and readability. Narrative adventures depend on writing, pacing and atmosphere. Roguelites and strategy games depend on decision depth and variance [II]. GoldKing is an action-adventure with roguelite risk, so control and readability are entry requirements. Its identity has to come from how gold and the King's character run through the loop.

### Diagnose one layer at a time

The brief's four-layer split maps onto P007's complaints:

| Layer | What it covers | P007 evidence | Diagnosis status |
|---|---|---|---|
| 1. Mechanical design | Timings (0.08/0.12/0.20 s sword), reach, i-frame window, enemy pattern | Not shown to be wrong, not validated | Unknown |
| 2. Interaction / control ("support") | How intent becomes action: facing, targeting, buffering | Attack direction 2/5; target-focus A/B strongly preferred | **Largely confirmed as the main problem** (one tester) |
| 3. Game feel ("physicality") | Acceleration, commitment, cancel windows, input buffering | Responsiveness 3/5; no buffer tested | Ambiguous |
| 4. Presentation polish ("amplification") | Sprites, VFX, SFX, hitstop, shake, telegraph art | Dodge feel 2/5, readability 2/5, attributed by the developer to placeholders | **Untested hypothesis** |

One caution from the canonical practitioner demonstration, Vlambeer's "Art of Screenshake": several of its "polish" steps are mechanical changes in disguise, such as time-to-kill, rate of fire and bullet speed ([DK Liao recreation](https://dkliao.itch.io/the-art-of-screenshake-recreation/devlog/451576/quick-breakdown-of-all-the-effects)) [DIP]. When GoldKing A/B-tests "feel," label each toggle by layer. Otherwise a mechanical fix will be credited to polish [II]. The full protocol is in section J.

---

## E. Anatomy of an effective gameplay loop

### Loops build mastery; arcs are spent

Daniel Cook's model is the most useful frame here. A **loop** is a cycle: the player's mental model prompts an action, the system gives feedback, and the feedback updates the model. Loops "deliver value through the act of being exercised." An **arc** is one-shot content, "a broken loop you exit immediately," which players "burn out on rapidly." Chaining arcs to extend a game produces a content treadmill. Loops are fractal, and "nested, dependent loops" produce rich dynamics. Cook's test is to strip out the arcs and see whether the loops still stand ([Lostgarden](https://lostgarden.com/2012/04/30/loops-and-arcs/)) [DIP/practitioner theory].

For GoldKing, the expedition is the loop. Folklore set-pieces, story beats and unique relics are arcs. The question for the First Integrated Playable is Cook's: **with the arcs removed, is explore → fight → collect → feel danger rise → decide still worth doing on the tenth run?** [II]. If it is not, more content will not save it.

### GoldKing's nested loops

The diagram labels each loop's status. Bracketed items are new proposals and are not approved.

```
MOMENT-TO-MOMENT (seconds)                         [Approved: combat-oriented; mechanics = Prototype Assumptions]
  move → read threat → strike/dodge → see/hear result → collect gold (feedback scales with success?) [EH]

ENCOUNTER / ROUTE (1–3 minutes)
  spot glint / path → choose detour → fight or avoid → gain gold/treasure → danger signal rises [EH: legible]

EXPEDITION (one run)                                [Approved Direction: two-phase structure]
  depart → explore → accumulate → "push on or go home?" ← the decision P005 did not yet produce
        → extract (secure haul)  OR  fail (lose unsecured haul — Prototype Assumption, untested)

SETTLEMENT (between runs)                           [Approved: light, primarily automated]
  return → secure → SEE CHANGES → characters react [EH] → invest/unlock
        → unlock changes NEXT expedition [Strong Rec.] → choose destination → depart

LONG ARC (hours)
  new regions/temptations/threats [Experimental] → settlement grows toward kingdom [Open Question]
  → story of "enough" advances, including through failure [Strong Rec.]
```

### When repetition satisfies and when it becomes grind

Dredge's developers stated their loop as "Go Out > Get Fish > Sell > Upgrade > Go Out > Get Caught At Night." The last step is the variable stake that keeps a routine cycle tense ([Game Developer](https://www.gamedeveloper.com/design/trawling-in-the-deep-how-black-salt-games-made-spooky-fishing-rpg-i-dredge-i-)) [GSO]. Their early fuel system required refuelling at every dock and "felt like a nothing transaction." They replaced fuel with time, "because we still wanted players to feel the excitement of being caught out at night" (same source) [GSO]. Combining Cook and Dredge gives a working rule [II, synthesis]. **Repetition satisfies when each cycle still updates the player's mental model and carries a variable stake. It becomes grind when the action is the same, the feedback is predictable, and only a number grows.** Too many options cause the opposite failure: "a variety of options stops being a joy and starts being a chore" ([Cleary](https://www.gamedeveloper.com/design/analysis-option-availability-and-loss-aversion-in-game-design)).

Dredge's fuel story warns directly about GoldKing's settlement return. Every return step that is cheap *and* mandatory, such as "click to deposit," "pay to heal" or "walk to the departure point," is a candidate nothing transaction. **Each step should either carry a decision or happen automatically.** [II → Strong Recommendation]

### Complementary loops must feed each other in both directions

Cult of the Lamb's Jay Armstrong: the game "only works when both sides of the game feed into the other... when one side is broken... the whole game falls apart." His example of cross-feeding was "making leveled-up followers give more hearts," where the base produces a combat resource. The two halves did not come together until shortly before release ([Unity](https://unity.com/blog/games/recipe-behind-smash-hit-cult-of-the-lamb)) [DIP].

GoldKing's Approved Direction already states that the loops should feed each other. What the evidence adds is *where* that usually breaks [II]:

- **Expedition → settlement** is easy. Gold grows the hoard, and P006's hoard growth (and shrinkage) was satisfying.
- **Settlement → expedition** is the half that goes missing. P006's sword, which opened bonus-gold containers, is the first instance. It is also exactly the kind of "arbitrary key" P006's own spec warned about.

The test is simple. **Can every settlement unlock be completed with "…so on my next expedition I can ___ differently"?** [EH]

---

## F. Engagement, progression, and replayability

### Three time horizons, with different evidence for each

Rigorous public research on onboarding windows is thin, and no credible retention benchmarks were found. The 30-second, 30-minute and 30-hour horizons are therefore analytical lenses, as the brief intends.

**First 30 seconds.** Lab evidence links need satisfaction within 20–40 minutes to preference to continue, with competence predicting actual continuation ([Ryan et al.](https://www.rochester.edu/warner/lida/wp-content/uploads/2022/11/02bfe513dd59366750000000.pdf)) [RSP]. The defensible priorities are responsive movement (P001 validated at Medium), immediately legible feedback, and one visible thing worth wanting, such as gold glinting off the path [II].

**First 30 minutes.** Show one complete expedition → settlement → expedition cycle with a visible consequence, and remove usability confusion. P006's coworker took longer than expected to find where to begin [II]. Steam refunds are allowed under two hours of playtime within 14 days ([Steam Refunds](https://store.steampowered.com/steam_refunds/)), which is why PC developers treat the first couple of hours as a critical evaluation window. No data on refund behaviour by playtime was found [DIP].

**Next 30 hours.** Here the evidence points to mastery, evolving context and story, not stat growth. This is also where two-loop games tend to stall (Dave the Diver, below) [GSO].

### Depth comes from a few combinable pieces

The best-documented low-budget depth strategy is a small vocabulary of simple, readable pieces that interact [DIP]:

- **Balatro.** LocalThunk's strategies "emerged from the system." He warns that something "can be overpowered in a way that excludes the player from experiencing other fun in the game." He retuned or cut weak jokers over a seven-month beta ([Game Informer](https://www.gameinformer.com/interview/2024/03/21/balatro-was-almost-called-joker-poker-and-other-details-from-its-creator)).
- **Breath of the Wild.** Its concept was "multiplicative game experiences using physics and chemistry," with art designed to "intuitively suggest" those interactions ([Thumbsticks, GDC17](https://www.thumbsticks.com/gdc17-designing-zelda-breath-of-the-wild/)).
- **Dredge.** Abilities were designed to be "useful in every zone," not "one trick ponies" ([Game Developer](https://www.gamedeveloper.com/design/trawling-in-the-deep-how-black-salt-games-made-spooky-fishing-rpg-i-dredge-i-)).
- **Spelunky.** A detailed design analysis describes it as "packed with detail, dynamics, and interplay," with consistent rules per environment ([Terrell](https://www.gamedeveloper.com/design/a-spelunky-game-design-analysis-pt-2)).

The approach fails in two ways. A dominant combination collapses the space, and too many weakly differentiated options add complexity without adding depth [II].

For GoldKing [II/EH], the depth budget should go into roughly 3–5 enemy behaviours that combine differently with carried wealth, terrain and treasure placement, not into many bespoke encounters. BotW's "art suggests the interaction" principle matters a great deal in 2.5D. If gold, cursed objects or terrain interact, the 2D sprites and 3D environments must telegraph it, or the depth stays invisible.

### Meta-progression should add options, not just stats

Hades' persistence is not tied to winning. Each return brings new dialogue, weapons, upgrades and story. Kasavin said "the thrill comes from the idea that the game can surprise you over and over again" and "difficulty has nothing to do with any of that" ([GameSpot](https://gamespot.com/articles/hades-changes-what-it-means-to-be-a-roguelike/1100-6483420/)) [GSO]. Dead Cells uses permanent "runes" that open blocked paths ([MCV/Develop](https://mcvuk.com/development-news/when-we-made-dead-cells/)) [GSO]. Complaints that roguelite meta-progression feels like grind exist mainly in community discussion, not design literature ([r/roguelites thread](https://redlib.reallyaweso.me/r/roguelites/comments/17u524f/i_really_hate_meta_progression_in_modern/k91m8tp/?context=3)) [community opinion only]. The inference is that **unlocks which add options (routes, tools, temptations) carry a weak loop less than flat stat boosts do, and expose it less** [EH].

### Pacing: the middle hours are the trap

Dave the Diver's director planned a mid-game story shift because the core loop "would likely have become boring." He still calls the latter-half pacing "a regret" ([Automaton](https://automaton-media.com/en/interviews/dave-the-divers-developers-arent-indie-but-making-a-small-scale-game-under-a-corporation-came-with-its-own-set-of-challenges-we-talk-to-mintrocket/)) [GSO]. GoldKing's expedition/settlement split already gives it contrast *within* a session, much as Dredge has day and night. The risk is sameness *across* sessions 5–20 [II]. The cheapest freshness lever is to change the context of known mechanics per region or tier, with a new danger source or a new kind of temptation, instead of adding mechanics [EH].

### Healthy replayability versus manipulative retention

Stardew Valley's creator deliberately avoided hyper-stimulating design, which he sees as causing burnout. He acknowledges the "chore simulator" criticism and says he would stop adding content if it became overwhelming ([KPBS/NPR](https://www.kpbs.org/news/2025/01/24/the-legacy-and-future-of-the-farming-game-stardew-valley)) [GSO]. Combined with the dark-patterns and wellbeing evidence in section B, GoldKing's guardrails can be simple [II → Strong Recommendation]:

- No timers or appointment play.
- No settlement decay while the King is away.
- No artificial grind gates.
- No monetized randomness.
- Rewards that open new play rather than paying the player to do what they already enjoy.

---

## G. What makes games distinctive and memorable

### Recombination around one fantasy beats novelty

Recent standouts mostly fuse familiar parts around a single fantasy [II]: Hades (roguelite plus family drama), Balatro (poker hands plus deckbuilder scoring), Dave the Diver (diving plus restaurant), Cult of the Lamb (roguelite plus base plus cult satire). The closest to real mechanical novelty, Outer Wilds and Tunic, are both knowledge-driven. *Novelty* is a surface difference that wears off. *Originality* is a coherent point of view that persists [II]. Cult of the Lamb's team needed about nine months of theme experiments to find "a player fantasy we could explain easily." Their advice is to pick a theme and three pillars and cut anything that doesn't support them ([Unity](https://unity.com/blog/games/recipe-behind-smash-hit-cult-of-the-lamb)) [DIP]. GoldKing already has its one-liner: *a charming, greedy exiled king clawing back his fortune*. **The work is to use it as a cutting tool, not to find it.**

### The mechanic should carry the message

Clint Hocking's "ludonarrative dissonance" describes mechanics and story pulling apart ([Wikipedia](https://en.wikipedia.org/wiki/Ludonarrative_dissonance)) [DIP]. Critics note that dissonance can also be deliberate. Walt Williams (Spec Ops: The Line) used it to portray the protagonist as a hypocrite and make players rationalize their own actions (same source). Brenda Romero's *Train* is the closest structural analogue to GoldKing's theme. Players efficiently load passengers onto trains and only later learn the destination is a concentration camp, so they feel complicit in their own optimization ([Wikipedia: Train](https://en.wikipedia.org/wiki/Train_(board_game))) [GSO].

GoldKing's version must not be preachy, because canon forbids reducing the theme to "greed is bad." The evidence points to the following Strong Recommendation [II/EH]:

- **Keep gold mechanically rewarding and fun to chase.** Let its *cost* surface through consequence, characters and value-versus-price moments, never through a tax on enjoyment.
- **Let the player feel the King's rationalization.** "Just one more chest" is the player's thought and the King's at the same moment. Williams' "hypocrite" framing suggests that mild, deliberate dissonance suits a proud, self-justifying protagonist.

### Peaks, ends, and reactivity are what people remember

Memory evidence in games is modest. Self-reported peak and end moments in a 26-player Hearthstone study strongly correlated with emotions recalled 24 hours later ([Piton et al. 2020](https://research.tilburguniversity.edu/en/publications/exploring-peak-end-effects-in-player-affect-through-hearthstone/)). Reordering identical content shifted perceived challenge, but changed fun and replay intent in only one of three small (n = 12) studies ([Gutwin et al. 2016](https://www.cs.mcgill.ca/~jeromew/data/COMP766/CHI2016/p5608-gutwin.pdf)) [RSP, small-N]. Hades' reactivity system checks run state, such as health below a threshold, and serves one of several weighted, pre-written events. The goal is "moments where you feel the game is paying attention" ([Game Developer](https://gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)) [DIP].

Taken together [EH], the evidence suggests designing a strong *end* to every expedition, including failed ones. The return ceremony (P006: watching the hoard grow) is already GoldKing's most positively reported moment. A failed run should end on a beat, such as a character reacting to how the King came back, not a blank loss screen.

### Identity that people can draw and retell

No credible quantitative research links specific features to fan art or word of mouth. What is documented is how small teams built recognizable identities cheaply. Hollow Knight chose hand-drawn 2D partly because 3D was more technically demanding, used bug characters because they were simpler to build, and gave the Knight a cloak that hides its arms to simplify drawing ([MCV/Develop](https://mcvuk.com/when-we-made-hollow-knight/)) [GSO]. Dead Cells removed the Prisoner's head because the design didn't stand out, and the character's silence pushed characterization into animation ([MCV/Develop](https://mcvuk.com/development-news/when-we-made-dead-cells/)) [GSO]. For GoldKing [II], the King's silhouette (crown, robe, belly, a visible hoard on his person) can do the same job. A comic, proud character who visibly reacts to wealth is a natural engine for anecdotes and fan art.

---

## H. Comparative game case studies

Twelve games follow: eight successes and four instructive cases of struggle or division. Each is selected for a specific GoldKing question. Developer-sourced claims are cited. Analysis that relies on well-known mechanics not checked here is marked.

### Case notes

**Hades / Hades II (Supergiant).** *Fantasy:* a defiant son escaping a dysfunctional divine family, where failure means "going home." *Why it works:* death *advances* narrative and relationships, through state-checked, weighted reaction events ([Game Developer](https://gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)). It was built in community early access. Hades II's 1.0 held 95% positive Steam reviews and a launch-weekend peak of 112,947 concurrent players, about double the original's peak of 54,240 ([GamesRadar](https://www.gamesradar.com/games/hades/hades-2s-1-0-update-continues-its-run-of-overwhelmingly-positive-steam-reviews-and-doubles-the-original-roguelikes-all-time-peak-player-count)). That suggests the model is reproducible. *Trade-off:* Supergiant accepted that "we have no idea… how things are going to be sequenced." *Weakness:* voiced reactivity is expensive. Commonly cited repetition complaints were not verified here. *GoldKing lesson:* borrow the *structure*, small weighted pools of state-checked lines, not the volume.

**Hollow Knight / Silksong (Team Cherry).** *Fantasy:* a small wanderer uncovering a ruined kingdom's tragedy, close to GoldKing's own ruined-kingdom theme. A core team of three plus a composer started from a game jam and raised A$57,138 on Kickstarter. Integration made changes hard to predict, and they built 150+ distinct enemies ([MCV/Develop](https://mcvuk.com/when-we-made-hollow-knight/)). Silksong's most common complaint is difficulty, including double damage. Gibson frames difficulty as optional "moments of steep difficulty" that can be mitigated through exploration ([Notebookcheck](https://www.notebookcheck.net/Hollow-Knight-Silksong-devs-address-the-game-s-steep-difficulty-as-an-important-part-of-the-game.1119282.0.html)). *GoldKing lessons:* cheap-to-animate character construction, and a scope warning. Losing currency on death and having to run back to it is widely known *(not verified in this research)*. When that kind of loss is combined with high damage and long runbacks, the loss stops creating tension and starts creating resentment [II].

**Dead Cells (Motion Twin).** Salvaged from a failed multiplayer tower-defence concept by keeping the strongest single-player prototype. It used "fewer, more impactful items" so that most runs stay viable, and rune-gated paths ([MCV/Develop](https://mcvuk.com/development-news/when-we-made-dead-cells/)). An estimated 40–50% of early-access changes came from player feedback, and "most important feedback is negative" ([Game Developer](https://www.gamedeveloper.com/design/how-player-criticism-helped-make-i-dead-cells-i-the-game-it-is-today)). *GoldKing lessons:* the lean loot philosophy is supported. Persistent traversal unlocks fit an authored world. Be willing to drop your own prototype assumptions, as the team already did with the speed penalty.

**Cult of the Lamb (Massive Monster).** The closest structural and technical analogue: action-roguelite plus base, 2D sprites in 3D space, mostly fixed camera, and custom lighting needed for the 2.5D setup. *Temptation design:* gold rewards for sacrifice felt too weak, so sacrifice became an instant level-up, and levelled followers give more hearts, so *invested* followers are *more* tempting to sacrifice. Sold 1M+ in its first week ([Unity](https://unity.com/blog/games/recipe-behind-smash-hit-cult-of-the-lamb)). *Weakness:* a low-authority critique says base demands interrupt runs and the late economy saturates ([Indiecator](https://indiecator.org/2022/09/08/cult-of-the-lamb-is-good-but/)). *GoldKing lessons:* temptation should scale with investment, and the *link* between loops should be prototyped early.

**Dave the Diver (Mintrocket / Nexon).** A day dive that feeds a night sushi restaurant, 8M+ sold, with a director who openly regrets the latter-half pacing ([Automaton](https://automaton-media.com/en/interviews/dave-the-divers-developers-arent-indie-but-making-a-small-scale-game-under-a-corporation-came-with-its-own-set-of-challenges-we-talk-to-mintrocket/)). Corporate backing makes it a poor scope benchmark. *GoldKing lesson:* the haul must have a visible destination. As widely known but *not verified in this research*, the fish you catch become that night's menu. A dual loop still needs planned escalation.

**Balatro (LocalThunk).** A solo hobbyist's game built on familiar rules, aiming to be "as low stakes as a crossword" ([LocalThunk blog](https://localthunk.com/blog/solitaire)). The signal that it worked was a friend voluntarily playing the prototype "20, 30, or 40" hours ([PC Gamer](https://www.pcgamer.com/games/roguelike/localthunk-had-made-hobby-games-in-the-past-but-realized-balatro-was-something-special-when-a-friend-revealed-he-had-played-it-for-20-30-or-40-hours)). It reached 5M sales by January 2025 ([Game Developer](https://gamedeveloper.com/business/balatro-sells-5-million-copies-after-end-of-year-spike)). *GoldKing lessons:* "number go up" is a close cousin of watching a hoard grow, and escalating feedback carries much of it. Measure *voluntary* replay.

**Outer Wilds (Mobius Digital).** Knowledge is the only progression. Physical processes and places "grab players' attention" more than found text does. A warning that would have spoiled a discovery was deliberately withheld ([Game Developer, GDC 2021](https://gamedeveloper.com/business/explaining-the-value-of-show-don-t-tell-storytelling-in-i-outer-wilds-i-)). *GoldKing lesson:* deliver myth through spectacle, such as a treasure seeker visibly turned to gold, and consider a knowledge layer of legends that point to authored treasure.

**Stardew Valley (ConcernedApe).** Solo, 41M+ players, deliberately low-stimulation, with an acknowledged "chore simulator" criticism ([KPBS/NPR](https://www.kpbs.org/news/2025/01/24/the-legacy-and-future-of-the-farming-game-stardew-valley)). Community restoration through collection, and a pay-instead route, are widely known *(not verified in this research)*. *GoldKing lessons:* the criticism validates the Rejected city-builder direction. A price-versus-value choice is thematically on point (see K).

**Dredge (Black Salt Games).** A small team with one scarce resource, time, tying the safe phase to the dangerous one. Pillars: "fishing should not be frustrating" and abilities "useful in every zone." Every feature was weighed against "the time investment" ([Game Developer](https://www.gamedeveloper.com/design/trawling-in-the-deep-how-black-salt-games-made-spooky-fishing-rpg-i-dredge-i-)). *GoldKing lesson:* express rising danger through something the player can *read in the world*, as Dredge does with darkness.

**Spelunky (Mossmouth).** Gold is optional to finishing the game. Robbing a shopkeeper makes you wanted for the rest of the run, an escalation of danger the player chooses ([Terrell](https://www.gamedeveloper.com/design/a-spelunky-game-design-analysis-pt-2)). *GoldKing lesson:* greed as *player-authored* risk fits the theme better than a fixed timer.

**Moonlighter (Digital Sun) — a divided case.** Broadly well received, but one detailed review found both the shop half and the dungeon half shallow, and the loop a checklist that "never changes" ([Windows Central](https://www.windowscentral.com/moonlighters-pc-review-fun-lacks-magic-touch)). *GoldKing lesson:* when each half of a dual loop is simplified to make room for the other, neither becomes deep enough on its own. Choose which half carries depth. For GoldKing that is the expedition.

**Diablo III auction house (Blizzard) — a struggled system.** The fastest path to power (shopping with gold) bypassed the intended reward source (killing monsters for drops). The director said it "really hurt the game" ([PC Gamer](https://pcgamer.com/diablo-3-auction-house-jay-wilson)). *GoldKing lesson:* if settlement gold buys top-tier power directly, the settlement replaces the expedition as the place where the King gets stronger.

### Comparison matrix

| Game | Defining appeal | Loop structure | Major strengths | Limitations / criticisms | Transferable principle for GoldKing |
|---|---|---|---|---|---|
| Hades | Death advances story; cast reacts | Run → die → hub (story, upgrades) → run | Reactivity; crisp combat; early-access iteration | Voice/narrative volume costly | State-checked, weighted reaction pools on every return |
| Hollow Knight / Silksong | Mysterious ruined kingdom; secrets anywhere | Explore → rest point; currency at risk *(unverified)* | Art chosen to fit scope; atmosphere | Silksong difficulty backlash; scope ballooned | Cheap-to-draw silhouettes; tune loss recovery |
| Dead Cells | Fluid combat mastery + builds | Run → unlocks → runes open paths | Fewer, impactful items; feedback-driven iteration | Procedural vs backtracking tension (dev-acknowledged) | Persistent traversal unlocks in an authored world |
| Cult of the Lamb | Cute lamb → cult leader | Crusade ↔ base, each feeding the other | Explainable fantasy; 2.5D sprites in 3D; temptation that scales | Loops clicked late; base interrupts runs (weak source) | Temptation scales with investment; prototype the link early |
| Dave the Diver | Everyman who excels at everything | Day dive → night restaurant | Haul visibly used; comedy | Director-admitted pacing regret; corporate scope | Haul needs a visible destination; plan mid-game escalation |
| Balatro | Breaking a familiar system | Short runs + optional meta goals | Simple pieces, emergent combos, juice | RNG / late difficulty *(unverified)* | Success-scaled feedback; measure voluntary replay |
| Outer Wilds | Curiosity; knowledge is progression | 22-minute loop; only knowledge persists | Show-don't-tell discovery | Single solve; no fallback when stuck *(unverified)* | Legends as persistent knowledge leading to treasure |
| Stardew Valley | Escape and rebuild a farm and community | Daily farm / explore / socialize | Low-stimulation pacing | "Chore simulator" | Visible restoration through accomplishment; price-vs-value fork |
| Dredge | Calm fishing with creeping dread | Go out → fish → sell → upgrade → caught at night | One readable scarce resource; abilities useful everywhere | Not researched in depth | Danger expressed through readable world state |
| Spelunky | Risky, systemic run-based adventure | Descend; optional gold; self-chosen escalation | Consistent rules, interplay | High difficulty, risk > reward | Greed as player-authored risk |
| Moonlighter | Shopkeeper by day, dungeon-crawler by night | Dungeon loot → shop pricing → gear → deeper | Clear dual-loop concept | Both halves judged shallow (one review) | Choose which loop carries depth |
| Diablo III AH | Loot-driven power fantasy | Kill → drop → equip, bypassed by trading | — | Shortcut hollowed the core loop | Strongest power comes from expeditions, not shopping |

### Patterns across the cases

Persistence turns failure into progress in every success above. What persists varies: narrative (Hades), knowledge (Outer Wilds), traversal (Dead Cells) or base growth (Cult of the Lamb, Stardew) [II]. Early access or heavy external playtesting is the norm among these hits, and each reports that feedback changed major systems [DIP]. The scope traps are just as consistent. Hollow Knight (three people, 150+ enemies), Silksong (years) and Dave the Diver (corporate resources) are unrealistic benchmarks for two brothers. Balatro and Stardew show that a solo developer can succeed through tight scope and reuse of skills they already had [II].

---

## I. GoldKing gameplay analysis

### What is settled, what is assumed, and what is new

| Element | Status | Evidence strength |
|---|---|---|
| 2.5D, 3D environments, 2D characters, controlled camera | Approved Direction | P001 Validated (Medium; one tester) |
| Hybrid persistent world; continuous open-feeling zones | Approved Direction | Not yet tested at scale |
| Roguelite expedition/risk/persistence without randomized rooms | Approved Direction | P005/P006 Iterate |
| Gold desirable; wealth → power + **external** danger | Approved Direction (2026-11-14) | P003/P004 support it (one tester); escalation untested |
| Two-phase expedition/settlement loop | Approved Direction | P005 + P006 Iterate (Medium for the integrated loop) |
| Light, primarily automated settlement; no city-builder | Approved Direction; city-builder Rejected | P006 positive but thin |
| Gold / Treasure / Relics only | Approved Direction | Untested |
| Lose all unsecured haul on failure | **Prototype Assumption** | **Untested** |
| Gold spill and theft | Prototype Assumption | P004 (one thief, cap 1 coin) |
| Opponent-focused facing | Promising result, **not approved** | P007 Iteration 1 (Medium, one developer) |
| P007 timings, dodge window, enemy behaviour | Prototype Assumptions | Low |
| Midas gilding | Open Question / future prototype | None |
| Heavy form, encumbrance, wealth playstyles, followers, milestone layers | Experimental Ideas | None |
| Procedural generation | Deferred ("authored macro-world, variable micro-content" is a Strong Recommendation) | — |

### Existing strengths worth protecting

**The core fantasy is legible and fresh.** An exiled, funny, greedy king who *wants* gold is instantly understandable, as Balatro's familiar rules were. It is also uncommon among top-down action games [II]. Canon's insistence that he genuinely loves gold is a design asset, not a constraint to work around. Temptation only works if the player shares the desire.

**The 2026-11-14 pivot to external danger was the right call.** It avoids taxing the fun of collecting, keeps gold desirable, and matches the pattern of successful push-your-luck games, where danger comes from the world rather than from the player's own controls [II]. The P003 record shows the team noticed a long-expedition problem the short test could not reveal. That was good judgment.

**The settlement constraints protect against documented failure modes.** "Light, automated, no chores" sidesteps the competing-loops problem attributed to Cult of the Lamb and Stardew [II].

**P006 produced the most positive moment on record.** The hoard visibly growing and, unexpectedly, *shrinking* after a purchase was satisfying. A physical, visible hoard is a peak-end asset and a fan-art asset [GSO, thin].

**The prototype discipline itself is a strength.** One question per test, pre-written success signals and outcome labels are what Valve calls treating "game designs [as] hypotheses" ([Valve GDC 2009](https://cdn.fastly.steamstatic.com/apps/valve/2009/GDC2009_ValvesApproachToPlaytesting.pdf)) [DIP].

### Design risks, stated plainly

**Risk 1: the greed decision does not yet exist in play.** In P005 the player explored both branches, felt tempted, and weighed the thief, and still collected all 25 coins before extracting. The thief could take at most one coin, once per run. That is not a test of greed tension. It is a demonstration that a full clear is currently a dominant strategy [GSO]. This matters more than any other risk, because the push-or-return decision is where GoldKing's theme and its gameplay meet. If clearing everything is always correct, "greed" is just thoroughness. P006 did not measure whether the 20-gold goal changed extraction timing (log: "not established").

**Risk 2: the evidence base cannot yet support the confidence levels the team will want.** P001–P005 and P007 were tested by one developer. P006 added two coworkers, but their findings came secondhand with no ratings. Output lines were mostly not captured. The curse of knowledge, practised expertise and ownership bias all inflate a designer's sense of understandability and readability [II]. Fresh-eyes testing is exactly what surfaced P006's navigation confusion.

**Risk 3: "it's just placeholder presentation" is untested.** It may well be right. But dodge feel 2/5, enemy readability 2/5 and *desire to fight again 2/5* could also reflect timing: a 0.50 s enemy windup with direction commit at 0.25 s, a 0.04–0.16 s i-frame window, and no input buffer. There is also an unresolved hit-area mismatch, where hits test the enemy's ground point so a sprite can visibly overlap the arc and still be missed. The research says polish amplifies clear action-outcome links and does not create them [RSP]. A test of under a day can settle this (K, item 3).

**Risk 4: gold pickup satisfaction (3/5) has been deferred as polish, but it may be core.** Gold is the central fantasy. Kao's findings suggest the fix is feedback that *scales with success* (a big haul feels bigger), not more uniform sparkle [RSP → EH].

**Risk 5: the loss-on-failure Prototype Assumption is high-stakes and untested.** Losing the whole unsecured haul could create real tension, or Silksong-style resentment if it combines with unreadable combat and long walks back. Hades' rule is that failure must leave something behind [DIP].

**Risk 6: economy saturation could break a canon guardrail.** If gold accumulates faster than it can be meaningfully spent, it stops being desirable. Late-game Cult of the Lamb (weak source) and Diablo III's fortunes both show this [II]. That would quietly violate "gold must remain desirable."

**Risk 7: the settlement becomes a passive progress bar.** Approved Direction avoids chores, which raises the opposite risk: a settlement that only *displays* progress and never changes the next expedition [II].

**Risk 8: Experimental Ideas accumulating before the core is proven.** Gilding powers, heavy forms, encumbrance, wealth playstyles, followers, reputation and milestone layers are each plausible. Together they are the feature creep that the 200-postmortem study and Cult of the Lamb's "we had to stop adding new stuff" warn against ([Unity](https://unity.com/blog/games/recipe-behind-smash-hit-cult-of-the-lamb)) [DIP].

**Risk 9: the middle hours.** Nothing yet answers what makes expedition 12 different from expedition 3 [II].

### Underdeveloped sources of enjoyment

Five things the evidence values have barely been touched:

- **Curiosity.** Partially revealed treasure, secrets and mythic spectacle; P002's breakables, digging and river-deposit ideas fit here.
- **Character reactivity.** The King's own voice reacting to wealth, loss and danger, and settlement characters reacting to how he returned.
- **Failure as story.** No failure rule exists yet.
- **Mastery beyond the first fight.** Combat has one enemy type so far.
- **Value moments.** Canon's "knows price, not value" has no mechanical expression yet.

These are in rough order of cost-to-benefit [II].

### Opportunities to make systems reinforce one another

Each pairing below strengthens two approved pillars at once without adding a new system. All are **Strong Recommendations** or **Experimental Ideas**, not approved:

- **Carried wealth → danger → presentation.** The more gold the King carries, the more the world *visibly* notices: glints draw eyes, thieves track the shine, music thickens. Danger becomes a readable world state, as Dredge does with night, rather than a hidden stat. *(Strong Recommendation; extends the 2026-11-14 Approved Direction.)*
- **Expedition outcome → settlement reaction → next expedition.** What the King brought back, lost, or nearly died for changes what characters say and what becomes available. *(Strong Recommendation.)*
- **Combat → gold.** Gold-based feedback is the success-dependent layer: a clean hit or perfect dodge earns a coin burst, a sloppy one doesn't. *(Experimental Idea.)*
- **Treasure → myth → curiosity.** Legends heard at camp point to authored places. *(Experimental Idea.)*
- **Gold → value versus price.** Some settlement improvements can be bought with gold *or* earned through people, relics or deeds. *(Experimental Idea; see K.)*

### Ideas that could make GoldKing distinctive

Three directions combine familiar parts in a way no case study does [II/EH]:

1. **The haul is visible on the King.** Wealth is carried visibly (approved), the visible shine draws danger (an extension of approved direction), and the return ceremony makes the haul physical at home.
2. **A protagonist whose voice is the temptation.** The King's comic rationalizations ("one more chest won't hurt…") voice the player's own greed. Cheap in text, and strong for character and theme.
3. **Value made visible.** Settlement growth shows *people and trust* alongside piles, so players can see the difference between price and value without being lectured.

### Where more mechanics are probably unnecessary

The following should stay on the shelf until the core loop passes its tests [II → Strong Recommendation]:

- **Generic crafting.** Already excluded by approved direction.
- **Procedural generation.** Deferred, correctly.
- **Separate encumbrance systems.** These would recreate the problem P003 superseded.
- **Wealth-state playstyles and a heavy form.** They overlap with gold-as-power and with weapon/relic builds.
- **Reputation as a separate meter.** Settlement reactions could carry it.
- **Gilding.** Leave it until combat and the gold economy are stable. It is the most thematic "big" mechanic, but it multiplies balance and readability problems that are not yet solved.

---

## J. GoldKing game design evaluation framework

*Status: Strong Recommendation (not Approved Direction). The framework adapts Valve, Nielsen/Bromley, Hodent and the miniPXI research to a two-person team. No source validates this specific framework; revise it from use.*

### Principles

The framework rests on five rules:

1. **Behaviour before opinion.** Valve weights what players do over what they say, keeps observers silent, and ignores testers' proposed fixes ([Valve GDC 2009](https://cdn.fastly.steamstatic.com/apps/valve/2009/GDC2009_ValvesApproachToPlaytesting.pdf); [GMTK](https://gmtk.substack.com/p/valves-secret-weapon)) [DIP].
2. **Usability before engage-ability.** "This isn't fun" splits into clarity problems and motivation problems ([IxDF on Hodent](https://ixdf.org/literature/article/design-for-joy-why-games-break-traditional-ux-rules)) [DIP].
3. **Small repeated rounds.** About five fresh users per round finds most usability problems, and several small rounds beat one large round ([NN/g](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/)). For games, plan six to cover no-shows. "Any playtesting is better than doing nothing" ([Bromley](https://gamesuserresearch.com/how-many-players-do-i-need-for-a-playtest/)) [RSP/DIP].
4. **No single score.** Surveys "remove nuance," and averages hide extremes [DIP].
5. **Pre-register.** Before each test, write five lines: question, hypothesis, success criteria, failure criteria, and what changes if it fails. This prevents rationalizing after the fact, a real risk when the tester is also the designer [II].

### Seven gates, evaluated roughly in order

Do not judge a later gate while an earlier one is failing.

| # | Gate | Key question | Primary evidence | Valid testers | Example observable criterion (illustrative) |
|---|---|---|---|---|---|
| 1 | Understandable | Can a new player figure it out? | Silent observation; think-aloud (usability only); pause-and-ask readability probes | **Fresh only** | Most fresh players find the departure point unaided; can explain what the enemy is about to do |
| 2 | Reliable | Does it always work as specified? | Automated invariants and regression suites | Automation | Zero invariant violations; no "that felt like a bug" |
| 3 | Responsive | Does input feel immediate and controllable? | Frame-counted latency; blind A/B | Self (blinded) + fresh confirmation | Input-to-response within target; forced-choice A/B preference |
| 4 | Satisfying | Does doing it feel good in itself? | Observed affect; forced-choice A/B; fake-juice and ablation tests | Fresh + self | Smiles, vocal reactions, repeats the action unprompted |
| 5 | Interesting decisions | Are there real trade-offs? | Choice telemetry + "why did you…?" + dominance simulations | Fresh + returning | Choices vary across players and runs; players state the trade-off; simulation shows no dominant strategy |
| 6 | Engaging after repetition | Does it hold up on the 5th–20th run? | Offered-stop protocol; returning testers; voluntary replays | Returning (Jason, familiar players) | Keeps playing past the offered stop; asks for another run; new strategies emerge |
| 7 | Contributes to the whole | Does it strengthen the loop and the themes? | Integrated sessions; "What is this game about?"; day-after recall | Fresh + team | Players spontaneously describe greed/risk tension; mention the feature when describing the game |

The latency target can draw on Mick West's practitioner guidance. He measured about 3–4 frames (≈50–67 ms) for responsive 60 fps games, judged a 200 ms delay "sluggish," and used a camera-and-frame-counting method ([Mick West, Game Developer](https://www.gamedeveloper.com/design/measuring-responsiveness-in-video-games)) [DIP]. The thresholds above are illustrative, not research-derived.

### Mapping to the brief's ten criteria

| Criterion | Gates | Observable behaviour to watch | Appropriate test |
|---|---|---|---|
| Immediate enjoyment | 1, 4 | Time to first deliberate action; first smile or vocal reaction; no early confusion | Fresh-player first 5 minutes, silent observation |
| Responsive controls / feel | 3 | Mis-swings (attack hits nothing while an enemy is in range); "I hit what I meant to" | Blind A/B in a fixed arena; frame capture |
| Player motivation | 4, 6 | Can state what they want next; departs again without prompting | Retrospective interview; offered-stop protocol |
| Meaningful decisions | 5 | Variation in extraction timing; ability to explain *why* they left | Expedition telemetry + "why did you go back?" |
| Challenge and mastery | 5, 6 | Death/loss causes change across runs; retries after failure without being asked | Death/loss log; returning testers |
| Exploration and curiosity | 1, 6 | Unprompted detours; "what did you want to check out?" | Route logging; post-session map sketch |
| Progression and rewards | 6, 7 | Reactions at the return ceremony; naming what they'll do with an unlock | Observation at the settlement; Wizard-of-Oz tests of unbuilt reactions |
| Replayability | 6 | Continues past the offered stop; asks to play again | Offered-stop protocol across sessions |
| Thematic / mechanical cohesion | 7 | Unprompted use of words like "greedy," "worth it," "risk" | "What is this game about?" asked *before* any framing |
| Memorability | 7 | What they recall and would tell a friend the next day | Day-after recall message (an interpretation, not a validated measure) |

### Confidence tags (adapted, not research-derived)

Attach one of three tags to every finding:

- **Low:** self-test only, or two or fewer testers.
- **Medium:** 3–5 testers including at least two fresh players, *or* a blinded self A/B plus automation.
- **High:** six or more fresh target players with behavioural data, *or* results replicated across two or more rounds.

By this standard, almost all current GoldKing findings are **Low**. P006's integrated-loop finding is borderline. That matches the prototype log's own caution.

### Diagnosis tags and the design-versus-presentation protocol

Tag every failure as one of: **Usability/presentation**, **Design/motivation**, **Tuning**, **Technical**, or **Unknown → next test**. Then use these cheap tests to move it out of "Unknown" [EH unless noted]:

1. **Debug-truth toggle.** Draw the true hitboxes, hurtboxes and active frames as ground decals, and colour-code windup, active and recovery. If ratings improve with the truth visible, it is a presentation problem: make the art show what the debug view shows. If ratings do not improve, it is timing or design.
2. **Exaggerated fake juice.** Spend under a day on oversized hitstop, flash, knockback and a loud placeholder sound. If feel jumps, the mechanic is sound and amplification was missing. If not, polish will not save it.
3. **Ablation.** Turn feedback off. If enjoyment barely changes, the mechanic carries itself, or the feedback is doing nothing.
4. **Slow motion (0.25–0.5× time).** If players succeed slowed down but fail at speed, the reaction window is too short for the telegraph. That is mechanical.
5. **Intent versus outcome.** Ask: "What were you trying to do? What did you expect?" Correct intent with a misread outcome points to presentation. No intent to engage (like P004's avoidance) points to design or motivation.
6. **Control toggles** (facing model, input buffer, cancel-window start), labelled by layer.
7. **Deciding rule.** If a problem persists across two presentation levels, crude-exaggerated and normal, classify it as design.

For hitstop in Godot, a *local* freeze is more controllable than global `Engine.time_scale` and allows Sakurai's "attacker keeps moving slightly." Pause the two actors' animation and physics for N ms. This is an implementation note not verified against Godot documentation in this research. Sakurai's eight hitstop techniques include shaking the victim more, keeping the hitbox in place, and scaling shake by camera distance ([Nintendo Wire summary](https://nintendowire.com/news/2022/12/12/this-week-in-sakurai-12-5-12-11-fine-tuning-hit-stop-and-cheating-the-system/)) [DIP].

### Automated versus human evaluation

Developers surveyed in a small pilot (n = 12) all playtested by hand, valued automation for crashes and stuck states, and judged that "feels right" needs humans. They saw agent-based testing as too costly for indies ([Politowski et al. 2022](https://ar5iv.labs.arxiv.org/html/2202.12777)) [RSP, pilot].

| Question | Automation can answer | Needs humans |
|---|---|---|
| Reliable | ✔ Gold conservation on spill and pickup; i-frame windows; extraction secures the haul; determinism (GoldKing's 696-check suites already do this well) | Perceived unfairness only |
| Responsive | ✔ In-engine input-to-state frame counts | ✔ Perceived responsiveness (camera method plus A/B) |
| Understandable | ✗ Can only verify that cues fire | ✔ |
| Satisfying | ✗ | ✔ |
| Interesting decisions | **Partly.** Headless simulations can show a dominant strategy, e.g. "extract at 50%" vs "full clear" expected value | ✔ Behaviour logs + "why" |
| Engaging after repetition | ✗ | ✔ |
| Contributes to the whole | ✗ | ✔ |

### Cadence and logistics for two people

The following is a suggested cadence [II]:

- **Weekly or biweekly micro-tests.** One to three people, one question, RITE-style fixes between sessions. In RITE, the team fixes a problem as soon as the cause is clear, sometimes after a single participant ([RITE](https://en.wikipedia.org/wiki/RITE_Method)).
- **One fresh-eyes round per milestone.** About five or six new target players, saved for gates 1, 5 and 7.
- **Treat fresh testers as single-use** for first-impression questions. Reuse them only for repetition and mastery questions.
- **Blind each other.** Use Jason as the fresh tester for features Quon built, and the reverse. Have one brother assign the A/B presets so the other is blind to them.
- **Use a short instrument if any.** If a standardized questionnaire is wanted, use the 11-item miniPXI (628 players; validity confirmed for 9 of 11 constructs) as a trend line across builds, not as a verdict ([miniPXI](https://www.researchportal.be/en/publication/minipxi-development-and-validation-eleven-item-measure-player-experience-inventory)). Avoid the full GEQ, whose factor structure was only partially supported ([GEQ entry](https://game-evaluation.github.io/questionnaires/repository/geq.html)) [RSP].
- **Steam Playtest once a store page exists.** It is free and runs as a separate app ([Steamworks](https://partner.steamgames.com/doc/features/playtest)) [DIP].
- **Keep the existing 1–5 ratings, but demote them** to within-person trend lines. Never average them across tester types.

---

## K. Prioritized opportunities for GoldKing

Ranked by expected impact relative to cost for a two-person team. Complexity estimates are rough judgments, not measurements. None of these is approved.

### 1. Put fresh players and lightweight telemetry behind every remaining claim — *Strong Recommendation*

| Field | Detail |
|---|---|
| Research principle | Behaviour over opinion; five fresh users find most usability problems; designer self-testing is weakest for understandability, difficulty and replay ([NN/g](https://www.nngroup.com/articles/why-you-only-need-to-test-with-5-users/); [Valve](https://cdn.fastly.steamstatic.com/apps/valve/2009/GDC2009_ValvesApproachToPlaytesting.pdf)) |
| Why it matters | Every system that defines GoldKing is currently Low confidence. Without this, the other nine items cannot be evaluated |
| Expected benefit | Catches usability and readability problems early (as P006 did); prevents building on false positives |
| Complexity | **Low.** An `EventLog` autoload writing JSON lines (timestamp, event, position, gold carried, health, extraction/loss cause) is hours of work. Recruiting is the real cost |
| Risks / trade-offs | Friends inflate *stated* enjoyment, so weight behaviour. Small samples flag problems but do not measure them. Needs a consent note for any recording |
| Existing or new | Strengthens the existing prototype workflow. No game system added |
| Smallest useful test | Next build: three fresh players who like action-adventure or roguelites, observed silently, with a five-line pre-registration, EventLog on, and the offered-stop protocol at the end |

### 2. Make push-or-return a real, legible decision — *Strong Recommendation* (tuning of an Approved Direction)

| Field | Detail |
|---|---|
| Research principle | Dominant safe strategies erase intended tension (Dead Cells). Push-your-luck danger must be readable (Dredge's night) and preferably player-chosen (Spelunky). Loss must be self-attributed to feel fair (Juul; [Cleary](https://www.gamedeveloper.com/design/analysis-option-availability-and-loss-aversion-in-game-design)) |
| Why it matters | This is where greed becomes play. P005 showed temptation without any change in behaviour (full clear, theft capped at 1 of 25) |
| Expected benefit | Each run produces a personal story ("I got greedy"); variety without new content; the theme felt rather than told |
| Complexity | **Medium.** Danger tiers tied to carried wealth (more or bolder thieves, a stronger pursuer at high wealth, a visible "shine" level), plus a loss dial for the untested failure rule |
| Risks / trade-offs | Too punishing produces Silksong-style resentment or players avoiding gold, which violates canon. Too soft produces P005 again. Must keep gold desirable: danger, never a tax on collecting |
| Existing or new | Strengthens the 2026-11-14 Approved Direction; adds escalation behaviours under its open questions |
| Smallest useful test | (a) A headless simulation comparing expected secured gold for "extract at 50/75/100% cleared" policies; if full clear always wins, the decision is broken by construction. (b) A greybox with two or three danger tiers and a partial-vs-total loss toggle, tested with three fresh players, measuring how many runs end with *voluntary early extraction* and whether players can explain why |

### 3. Diagnose combat one layer at a time before redesigning or polishing — *Strong Recommendation*

| Field | Detail |
|---|---|
| Research principle | Amplification alone can reduce motivation; success-dependence raises it ([Kao 2024](https://spiral.imperial.ac.uk/entities/publication/253c32f5-d124-4a23-88b5-9aaaf114608d)). Impact feel tracks hitstop and audiovisual coherence ([Lin et al.](https://arxiv.org/pdf/2208.06155)). Support (streamlining) is a distinct lever ([Pichlmair & Johansen](https://ar5iv.arxiv.org/html/2011.09201)). Attack tokens limit simultaneous attacks ([Doom 2016 AI](https://www.gamedeveloper.com/design/cyber-demons-the-ai-of-doom-2016-)) |
| Why it matters | "Desire to fight again 2/5" is the most worrying P007 number, and the placeholder explanation is untested |
| Expected benefit | Avoids two expensive mistakes: polishing a flawed mechanic, or redesigning a sound one |
| Complexity | **Low to medium.** Debug-truth decals, a fake-juice toggle, an attack/dodge input buffer, and a recovery-cancel slider are each hours to a day |
| Risks / trade-offs | Self-tests of feel are only valid blinded. Multi-enemy targeting (still an Open Question) may change everything, so test it early |
| Existing or new | Strengthens P007's Prototype Assumptions; no new mechanics |
| Smallest useful test | A fixed arena with dodge conditions A (current), B (+ buffer + recovery cancel), C (B + i-frame tint + near-miss cue), and readability with debug decals on/off. Then two or three enemies comparing nearest-target auto-face against direction-weighted soft focus, with one melee attack token. Counterbalanced forced choice, three or more fresh players, and mis-swing counts |

### 4. Make gold feedback scale with success — *Strong Recommendation*

| Field | Detail |
|---|---|
| Research principle | Success-contingent feedback beats uniform amplification; medium beats extreme (Kao 2020/2024). Balatro's escalating tallies [II] |
| Why it matters | Gold is the central fantasy, and P002 satisfaction is stuck at 3/5. Pickup is already fully learned, so context must carry it |
| Expected benefit | Collecting feels like *getting rich*, not like vacuuming coins; big hauls feel big; supports the visible-wealth Approved Direction |
| Complexity | **Low.** Pitch and pile-up escalation within a streak, a bigger burst for treasure than for coins, a count-up at extraction, a hoard that grows in steps |
| Risks / trade-offs | Over-juicing harms readability in fights (P007 readability is already weak). Audio quality is a real skill and may need outside help |
| Existing or new | Strengthens P002's working baseline and P006's hoard |
| Smallest useful test | A/B of a streak-escalating pickup sound versus the current sound, plus extraction count-up on/off, forced choice by three fresh players and observation of whether they chase coin streaks |

### 5. Make the settlement change the next expedition — *Strong Recommendation*

| Field | Detail |
|---|---|
| Research principle | Loops must feed both ways (Cult of the Lamb). Unlocks should add options. The strongest power should come from the core loop, not from shopping (Diablo III) |
| Why it matters | Prevents both the passive progress bar and the shop shortcut. Answers "why go out again?" |
| Expected benefit | Each return creates a concrete intention for the next run; replay motivation (P006 hypothesis 2, unmeasured) has a mechanism |
| Complexity | **Medium.** A few unlocks that each change a decision: a new route, a tool that opens a class of secrets, information about a region's dangers, a way to bank part of a haul mid-expedition |
| Risks / trade-offs | Each unlock is new content; keep them few. Avoid "arbitrary keys," which P006's sword risked |
| Existing or new | Strengthens the approved loops; uses the approved Relics category |
| Smallest useful test | Two settlement unlocks in the integrated playable, each completing "on my next expedition I can ___." Ask testers before they depart what they plan to do differently |

### 6. Paper-model the gold economy before adding sinks — *Strong Recommendation*

| Field | Detail |
|---|---|
| Research principle | Economy saturation makes the core reward meaningless (Diablo III fortunes; late-game Cult of the Lamb, weak source) [II] |
| Why it matters | "Gold must remain desirable" is canon. Inflation would quietly break it in hour 10 |
| Expected benefit | Gold stays wanted for the whole game; prices and danger tiers can be tuned together |
| Complexity | **Low.** A spreadsheet of income per expedition tier versus meaningful sinks across the intended arc |
| Risks / trade-offs | Paper models are wrong in detail. Treat them as a sanity check, not a balance pass |
| Existing or new | Strengthens the approved loot philosophy |
| Smallest useful test | One spreadsheet answering: at expedition 5, 10 and 20, what can the player do with their next 100 gold that they cannot already do? |

### 7. Make failure and return reactive — *Strong Recommendation* (structure) / *Experimental Idea* (content)

| Field | Detail |
|---|---|
| Research principle | Failure must leave something behind; reactivity makes "the game… paying attention" (Hades, [Game Developer](https://gamedeveloper.com/design/how-supergiant-weaves-narrative-rewards-into-i-hades-i-cycle-of-perpetual-death)); peak-end memory (small-N evidence) |
| Why it matters | Makes the untested loss rule tolerable; serves the canon tone of "laugh at him while caring about him" |
| Expected benefit | Failed runs become memorable beats; the King's personality appears through play |
| Complexity | **Low to medium.** A small pool of state-checked, weighted text lines (returned rich, returned broke, robbed, nearly died, failed), first spoken by the King and later by settlement characters |
| Risks / trade-offs | Writing load grows; repetition wears thin. Keep the pool small and weighted |
| Existing or new | A new but tiny system; strengthens the settlement and the loss Prototype Assumption |
| Smallest useful test | Wizard-of-Oz: during a fresh-player session, one brother types or reads a reaction line on return. Observe whether players react and whether they want to see the next one |

### 8. Add a legends-and-rumours knowledge layer to authored treasure — *Experimental Idea*

| Field | Detail |
|---|---|
| Research principle | Information gaps drive curiosity (Loewenstein); curiosity predicts playtime (Kao 2024); knowledge as progression and spectacle over text (Outer Wilds) |
| Why it matters | Gives authored zones a reason to be revisited without procedural generation (Deferred); delivers myth cheaply |
| Expected benefit | Exploration with intent; folklore told through discovery |
| Complexity | **Low to medium.** Rumours are text; payoffs are authored secrets the levels need anyway |
| Risks / trade-offs | Rumours that point to nothing teach players to ignore them (Starfield's "empty" lesson) |
| Existing or new | Strengthens the approved authored world and secrets |
| Smallest useful test | One rumour at camp pointing to one hidden cache. Do players go looking unprompted, and do they remember it the next day? |

### 9. Price versus value at the settlement — *Experimental Idea*

| Field | Detail |
|---|---|
| Research principle | The mechanic carries the message (Train; ludonarrative harmony); temptation that scales with investment (Cult of the Lamb) |
| Why it matters | Expresses canon's "knows price, not value" in play, which no current system does |
| Expected benefit | Thematic identity; memorable choices; gold remains the attractive shortcut |
| Complexity | **Low** per instance (a few settlement improvements with two routes: pay gold, or bring a person, relic or deed) |
| Risks / trade-offs | Can feel preachy if the "value" route is always correct. Both routes must be legitimate. Must not make gold feel bad |
| Existing or new | Uses existing settlement and relic categories |
| Smallest useful test | One improvement with both routes in the integrated playable. Watch which route players choose and ask why |

### 10. Gold as a systemic object, including gilding — *Open Question* (Deferred until 1–5 pass)

| Field | Detail |
|---|---|
| Research principle | Multiplicative systems create depth on a budget, *if* the art makes the interactions readable (BotW) |
| Why it matters | Potentially GoldKing's signature mechanic, fusing power, temptation and myth |
| Expected benefit | High distinctiveness, combinatorial variety |
| Complexity | **High.** Interacts with combat readability, the economy, enemy design and art |
| Risks / trade-offs | Multiplies every unsolved problem above; classic feature creep if started early |
| Existing or new | New system (currently an Open Question / future prototype in the Decision Log) |
| Smallest useful test | After combat and the push-or-return tests pass: one gilding interaction (gild an enemy so it becomes slow and valuable but dangerous to carry), one arena, three fresh players |

---

## L. Final conclusions and practical next steps

**1. What are the most important qualities of a great game?**
A clear, desirable fantasy; controls that turn intention into action; feedback that ties outcomes to the player's skill; decisions with real trade-offs; and a few systems that combine and keep teaching something new. On top of that, a coherent identity in which mechanics express the theme. The evidence weights *control and clarity* first and *curiosity* most for long-term pull. Content volume and visual fidelity matter only once those are in place.

**2. What makes gameplay immediately enjoyable?**
Responsive, intuitive control that makes the player feel competent within minutes, legible feedback, and something visibly worth wanting. For GoldKing: the King moving well (validated), gold glinting off the path, and the first fight reading clearly. That last one is not yet true.

**3. What motivates players to continue and return?**
Mastery that is still growing, curiosity about what lies past the next edge, choices that produce personal stories, and a home that reacts and opens new options. Healthy return comes from "I want to see/try ___," not from timers or obligation. The best small-sample signal is behavioural: the player asks for another run, or keeps going past an offered stop.

**4. What makes a gameplay loop genuinely satisfying?**
Each cycle updates the player's mental model and carries a variable stake. Effort maps visibly to reward. The end of each cycle is a moment, not just an accounting step. In a two-phase game, each phase changes what the other one means.

**5. How do strong games maintain interest without excessive content?**
Through a small vocabulary of simple, readable pieces that combine (Balatro, BotW, Spelunky). By recontextualizing familiar mechanics in new places (Dredge). Through unlocks that add options instead of stats, and reactivity that makes repeats feel different (Hades). Arcs are spent; loops are reusable.

**6. What makes a game memorable?**
Peaks and endings, characters with personality who react to the player, moments the player authored ("I got greedy and lost it all"), a recognizable art identity, and a theme carried by a verb. Memorability is mostly a product of cohesion and character, not novelty.

**7. How do developers balance mechanics, loops, narrative, and presentation?**
By sequencing rather than weighting. Prove control and readability first. Then prove the loop with placeholder arcs (Cook's test). Add only the presentation needed to evaluate feel, tied to success. Let narrative ride the loop through reactivity rather than sit beside it. Genre sets what is non-negotiable. For an action-adventure that is control and readability.

**8. What common design mistakes should GoldKing avoid?**
Specifically:

- a dominant safe strategy that erases greed;
- a settlement that either nags or only displays progress;
- settlement gold that buys power faster than expeditions earn it;
- gold inflation that makes gold boring;
- polishing combat before diagnosing it;
- treating one developer's ratings as validation;
- accumulating Experimental Ideas (gilding, heavy forms, followers, reputation) before the core passes;
- scale without density in zones;
- loss rules that feel cheap rather than self-inflicted;
- assuming the expedition loop will carry hours 5–15 without escalation.

**9. What are GoldKing's greatest opportunities to create a distinctive player experience?**
Making greed a *felt decision*: a visible hoard the world notices, temptation the player authors, losses the player owns. Pairing it with a King whose comic voice speaks the player's own rationalizations, and a settlement that shows the difference between price and value. No case study combines a lovable greedy protagonist, visible carried wealth that draws danger, and a home that mirrors what that greed cost and earned. That combination is GoldKing's opening, and almost all of it builds on Approved Direction rather than new systems.

**10. What should the team focus on learning and validating during the First Integrated Playable phase?**
The First Integrated Playable should be a greybox *loop slice*, not a polished vertical slice. Ron Gilbert calls the vertical slice "one of the dumbest things the game industry has ever come up with" while insisting on prototypes ([Grumpy Gamer](https://grumpygamer.com/vertical_slice)) [DIP]. Polish only the elements whose feel is under test. Its scope is not approved; the following is a **Strong Recommendation** for its questions and criteria:

| Priority question | Smallest evidence that would answer it | Example success signal (illustrative) | Example failure signal |
|---|---|---|---|
| Does push-or-return produce different actions, not just feelings? | EventLog of extraction timing + "why did you go back?" + headless policy simulation | Several fresh players voluntarily extract early on some runs and can say why; simulation shows no dominant policy | Everyone full-clears; or players stop collecting gold to stay safe |
| Does combat feel good once control and readability are fixed? | Layered toggles (section J), 2–3 enemies, counterbalanced forced choice | Fresh players prefer the tuned build and mis-swings drop; "desire to fight again" rises across *behaviour* (retries) | Problems persist across both presentation levels, so treat them as design problems |
| Does the settlement make players want to leave again? | Offered-stop protocol; pre-departure "what will you do differently?" | Testers name a plan enabled by an unlock; continue past the offered stop | Return becomes a menu chore; players can't say why they'd go back |
| Is failure tolerable and meaningful? | Partial-vs-total loss toggle; reaction lines; attribution question | Players say "I got greedy"; retry unprompted | "That was cheap"; quitting after a loss |
| Do fresh players understand the game without coaching? | Silent first-session observation | Most find the departure point, extraction and owned items unaided | Repeated P006-style confusion |
| What do players think the game is about? | "What is this game about?" before any framing; day-after recall | Unprompted mention of greed, risk, the King | Generic "top-down action game" |

**Practical next steps, in order:**

1. Build the EventLog and a feel-debug panel (toggles and sliders as data resources).
2. Run the dominance simulation on the P005/P006 expedition.
3. Run the one-day fake-juice / debug-truth combat test.
4. Write the five-line pre-registrations for the questions above.
5. Recruit about six fresh target players for one milestone round, and use Jason as a blind tester between rounds.

Only after these should the team decide which Experimental Ideas earn a prototype.

### Limitations of this research

- **Evidence quality varies.** Much of game-design knowledge is practitioner lore. Several academic findings rest on small samples (peak-end studies with 12–26 participants; adaptive-difficulty studies with 20–40). SDT's game evidence is mostly short-session and correlational. The strongest single experiment (Kao et al. 2024, n = 1,699) used one custom action RPG.
- **Some sources are weak.** Cult of the Lamb's structural criticism comes from one low-authority blog, and Moonlighter's from one review. Several well-known mechanics are marked unverified. Industry-scale failure cases (Anthem, Redfall, FFXIV) map imperfectly onto a two-person team, and no duo-indie postmortem study was found.
- **Some topics went unresearched.** These include Hades' aim assist, top-down dodge frame data, design-pillar talks, Moonlighter's developers, and extraction-shooter loss design. Recommendations that touch them are labelled as hypotheses.

### Suggested documentation updates

If the team approves any of the above, the natural homes are:

- the **Decision Log**, for a status entry on the evaluation framework and on loss-rule testing;
- the **Prototype Log**, for adopting the confidence tags, diagnosis tags and pre-registration header;
- the **Gameplay Foundation** §5 and §6, for push-or-return escalation and settlement-to-expedition unlocks.

Until then, everything in this report remains a recommendation, an experimental idea, or an open question.
