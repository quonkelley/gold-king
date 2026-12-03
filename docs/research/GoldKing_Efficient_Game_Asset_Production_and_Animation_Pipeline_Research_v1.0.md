# GoldKing — Efficient Game Asset Production & Animation Pipeline Research

**Version:** 1.0 · **Research date:** 2026-11-28  
**Status:** Supporting research / Strong Recommendations and Experimental Ideas only.  
**Audience:** GoldKing Asset Development & Art Pipeline workshop; Quon and Jason.  
**Authority:** GoldKing's current project sources and explicit human decisions take precedence. This report neither changes canon nor authorizes implementation, purchases, AI use, art direction, or First Integrated Playable (FIP) scope.

## 1. Executive summary

**Central conclusion:** GoldKing's best opportunity is to combine original human artwork with repeatable technical processes. The visual output can remain expressive, stylized 2D even if some underlying animation is constructed in 3D. The immediate need is not a commercial asset factory: it is to make combat, treasure and exploration sufficiently expressive that gameplay can be judged fairly.

**Strong Recommendations:**

- **Now:** acquire a small licensed placeholder kit with genuine directional attack, movement, dodge and hurt poses; add creature anticipation and retreat, a woodland/ruin kit, and coherent impact and treasure sounds. Start with free options. No final aesthetic commitment.
- **FIP candidate:** use a replaceable `AnimatedSprite3D` visual layer, a compact animation contract and simple deterministic import tools. Pair one provisional original King design with one provisional creature and a small authored road/waystation art kit, if approved within the milestone scope.
- **Production candidate A:** original character art → reusable 3D rig and animation → automated directional sprite rendering → selective drawn corrections and effects. Highest-priority workflow to investigate for a directionally expressive, equipment-oriented hero; not necessarily the cheapest first asset.
- **Production candidate B:** modular 2D cutout/skeletal art, with separate views, hand-authored extreme poses and occasional baked frame sequences. Particularly promising for dialogue, humanoid NPCs, creatures and idle behaviors.
- **Production candidate C:** reduced-frame hand-drawn artwork supported by pose reference and reusable timing templates. Retain for hero identity, stylized attacks, distinctive creature motion, portraiture and special moments; measure the cost before applying it to the entire cast.
- **Environment candidate:** a few reusable meshes, material palettes, modular architecture, and handcrafted compositions. Procedural *asset creation* is compatible with authored *level design*; do not infer that procedural world generation is approved.
- **Emerging tools:** test assistive motion estimation and procedural tools before generative image/model pipelines. Evaluate total cleanup and revision time, not generation speed alone. Recommend no unreviewed AI-generated release assets or live generation; this is a proposed risk-control policy, not an approved team rule.

### 1.1 Evidence and method

The report reviews all six available project documents, official tool manuals and pricing/licensing pages, original asset creator listings, first-person developer breakdowns, and relevant platform guidance. External prices are listing snapshots in USD unless noted, not quotes or commitments; tax, sales and plan changes may alter them. No asset archives were downloaded, installed, or tested in Godot. File format details not stated by the creator are marked unverified. Vendor feature and training statements are attributed rather than treated as independent audits. Time ranges, budgets and evaluation judgments are planning hypotheses, not published benchmarks. No reliable directly comparable small-studio person-hour dataset was found in the sources reviewed. The case studies demonstrate methods, not universal productivity ratios.

### 1.2 GoldKing requirements and actual evidence

| Source | Relevant finding or authority | Consequence for asset research |
|---|---|---|
| `GOLDKING_CONTEXT.md` | Established Canon: charismatic, good-hearted, proud, wealth-loving, flawed exiled King; folklore, temptation, value versus price, redemption. Final appearance open. | A readable, endearing silhouette and expressive acting are higher priority than generic knight polish. Gold must look desirable. |
| `GOLDKING_DECISION_LOG.md`, Nov 11, 17, 27 | Approved: 3D environments, stylized 2D characters, controlled elevated camera; FIP **planning only**; Expressive Adventure Combat philosophy; merchant, Sunseed, Glimmer and Adventure 01 creative directions with bounded approvals. | Use fixed-view advantages. Do not commit camera angles, targeting, roster, creature anatomy, quest, pipeline or FIP scope. |
| `GOLDKING_GAMEPLAY_FOUNDATION.md` §§1–2, 5–9 | Connected authored zones; visually communicate wealth; responsive controls; readable creatures and different weapon playstyles eventually. | Need locomotion independent of aim, truthful attack poses, flexible revision, visible equipment and efficient environmental reuse. |
| `GOLDKING_PROTOTYPE_LOG.md` P001 | Validated, Medium: movement/camera readability in small gray box. Current starting configuration perspective FOV 45°, camera pitch 52° below horizontal, 12 m distance, approximately 1.6 m sprite, Y billboard, alpha cut, unshaded; Mobile renderer retained at prototype stage. | Use these as controlled test inputs, not permanent asset specifications. |
| Prototype Log P002 | Iterate: floating coin recognition 5/5, satisfaction 3/5; sound and effect quality constrained learning. | A better pickup sound/impact treatment is research instrumentation, not cosmetic luxury. |
| Prototype Log P006 | Integrated return/merchant/hoard was promising; ownership of bought sword was not always clear. | A visually distinct equipped item should be apparent both in camp and field. |
| Prototype Log P007 | Iterate: target focus improved one developer's perceived control/engagement (Medium confidence); dodge feel and enemy attack readability 2/5 in first playtest, with presentation a major confound; wider conclusions Low confidence. | Improve poses, facing, tell, contact, recovery, and feedback while preserving control tests. Do not assume animations alone fix combat. |
| `GoldKing_Phase3_Research_Application_Working_Reference.md` §§3–8 | Working reference: minimum evaluable feel, gold pleasure, discovery, homecoming, distinctiveness; controlled comparisons. | Separate asset quality from game mechanics and measure player behavior. |
| `GOLDKING_EARLY_ADVENTURES_WORKING_v0.2.md` | Waystation, cooperative cargo recovery, woodland road, Sunseed investigation, Glimmer behavior, merchant stall. Creative blueprint approved; particulars and FIP scope not approved. | Useful representative art test subjects, not a mandated asset list or final visual brief. |

**Scope distinction:** the project is beyond the abstract foundational test cycle, not beyond experimentation. Better art should reduce ambiguity in tests. The eventual animation pipeline should follow the game's combat needs rather than dictate them.

## 2. Immediate prototype asset recommendations

### 2.1 Directional humanoid assets — ranked by fit, not production art quality

| Creator/listing (direct source) | Price snapshot | Coverage and format information | License and limitations |
|---|---:|---|---|
| [RGS_Dev — Animated 2D Top Down Character](https://rgsdev.itch.io/free-animated-2d-top-down-8-directions-character-warrior-by-rgsdev) [A1] | Free / pay what you want | 8 directions; idle, walk (armed variants), run, attack, defend, hurt, death, forward roll. Creator states 1024×1024 resolution and 179 MB ZIP; exact sheet/frame layout and source format not confirmed. | Modification and commercial/noncommercial games allowed; no resale/redistribution even modified. Creator marks no generative AI. Strong high-resolution proxy; downsample and check pivots. |
| [SmallScaleInt — 8-Directional top-down character pack](https://smallscaleint.itch.io/8-directional-top-down-character-pack) [A2] | Free knight; paid files from $7.60 at check | 64×64 sprites; free knight with shadowed sheets; paid nine characters with individual sprites and shadowless sheets; broad attack, locomotion, backward run, strafe, damage, roll/fly and effect coverage. Verify exact clips per character. | Commercial use, modification, no required attribution; no raw redistribution/sublicensing. Creator marks no generative AI. Free knight is especially useful for independent movement/facing tests. Baked shadows may clash with scene lights. |
| [Seruwin — Sprite Base, 8 Direction](https://seruwin.itch.io/sprite-base-v1) [A3] | $5+ | 48×48 cells; 3-frame walk/run, 6-frame roll, 10-frame sword swing, all eight directions. ZIPs; editable project format not stated. | Commercial use/modification allowed; no sharing, resale, transfer, redistribution or logo use. Creator marks no generative AI. Idle/hurt not listed; confirm team access rights. |
| [MediArt — 8-Direction Pixel Character Base](https://mediart.itch.io/8-direction-pixel-character-base) [A4] | $3+ | Hand-drawn eight views; idle, walk, run, sneak, hurt, death and two sword combo sequences; Aseprite-oriented workflow. Dodge not listed. | Commercial use/modification after purchase; no redistribution; credit optional. No generative AI creator label. In development; future weapon roadmap is not current coverage. |
| [Antahonist — Free Top-Down Adventurer](https://antahonist.itch.io/top-down-adventurer) [A5] | Free listing | Eight facings, idle plus seven walk frames; transparent, feet-aligned sprites per listing. | Combat not listed; license details not verified here. Candidate only after license check, not first pick. |
| [Gamekrazzy — 8-direction Top Down Character](https://gamekrazzy.itch.io/8-direction-top-down-character) [A6] | Free / pay what you want | Walking, rolling, attacks and sword, 8 directions. | Listing invites use but no sufficiently explicit commercial terms in inspected main description. Obtain clarification before commercial use. Prefer clearer alternatives. |

**First action:** compare RGS_Dev with the free SmallScaleInt knight at actual P007 camera distance. Use the one whose forward/diagonal swing and dodge are easiest to read, not the one with the prettiest preview. The paid SmallScaleInt files are worth considering if the baked shadow becomes misleading, if additional opponents are needed, or if the direction-independent movement test requires more compatible animations. No pixel-art style decision follows from using a pixel-art proxy. Do not use a visible crown as proof of final character design or make one of these characters the commercial King.

### 2.2 Creature assets and Glimmer proxy

| Source | Price / license | Coverage / caveats |
|---|---|---|
| [Elthen — Porcupine Sprites](https://elthen.itch.io/2d-pixel-art-porcupine-sprites) [A7] | Pay what you want; creator permits commercial games with supplemental conditions; consult linked license and archive it. No resale/redistribution or NFT use according to creator clarification. | 32×32 spritesheet; movement, attack, damage, death. Directional coverage and idle not stated. Useful as a small woodland creature behavior proxy, not necessarily eight directions. Replace defeat death with a retreat pose if appropriate. |
| [Quaternius — Ultimate Animated Animal Pack](https://quaternius.com/packs/ultimateanimatedanimals.html), [LowPoly Animated Animals](https://quaternius.itch.io/lowpoly-animated-animals) [A8] | CC0; free downloads indicated | LowPoly listing: six animals with idle, walk, run, jump, death; FBX, OBJ, Blend. OBJ does not contain animations. Render one into sprites in Blender, add anticipation/attack or use procedural body motion for a proxy. |
| [Quaternius — Animated Monster Pack](https://quaternius.com/packs/animatedmonster.html) [A9] | CC0; free pack candidate | Animated monster meshes; inspect specific clip roster and download formats before use. Strong fallback for rendering a readable threat; do not assume creature or art identity fits Glimmers. |

**GoldKing-specific minimum:** idle/scavenge, orient or notice, readable protective warning, lunge or strike, recoil, recover, retreat. Start with one creature and use animation timing plus a head/body lean, tail or ear movement, and a dust burst to distinguish intent. No creature death asset is necessary to test the preferred retreat treatment. Enemy logic and hit area are independent from the visual. If a stock creature lacks a warning, author a two- or three-pose anticipation rather than silently treating its attack as a complete test.

### 2.3 3D environment, treasure and equipment sources

| Source | Price / license | Contents and integration |
|---|---|---|
| [KayKit — Forest Nature Pack](https://kaylousberg.itch.io/kaykit-forest) [A10] | Free 100+ models; Extra $9.99+; Source $14.99+; CC0 | Trees, bushes, stones, grass; paid variants/terrain; editable Blend source tier. Use glTF where supplied, select a small subset; do not import every recolor. |
| [KayKit — Dungeon Pack](https://kaylousberg.itch.io/kaykit-dungeon-pack) [A11] | Free ~200 assets; Extra $7.95+; Source $11.95+; CC0 | Modular walls/floors/stairs and props, GLTF/FBX/OBJ variants; source Blend paid. July 2026 update rebranded remastered version; avoid legacy pack. Adapt arches, broken masonry, crates and treasure props after checking archive. |
| [Kenney — Fantasy Town Kit](https://kenney.nl/assets/fantasy-town-kit) [A12] | Free, CC0 | 3D fantasy town structures and wall modules. Useful for a road camp, distant kingdom silhouette, and market; verify supplied format in archive. |
| [Quaternius — Ultimate Stylized Nature](https://quaternius.com/packs/ultimatestylizednature.html) [A13] | Free basic pack, CC0 | FBX, OBJ, glTF, Blend advertised; alternative stylized vegetation library. Prefer one coherent kit over mixing incompatible shape styles. |
| [KayKit — Adventurers](https://kaylousberg.itch.io/kaykit-adventurers) [A14] | Free base, CC0 | Five rigged stylized humanoids; glTF and compatible animation pack. Useful to test 3D-to-sprite rendering and equipment. Verify weapon/action inventory. |
| [Quaternius — Universal Animation Library](https://quaternius.com/packs/universalanimationlibrary.html) [A15] | CC0; subset free, full/source tier paid, amount not verified | 120+ animations across full library, directional locomotion/combat/emotes; FBX/GLB, Blend source tier; in-place and root-motion exports. Verify which sword/dodge/hit motions are free. |
| [Poly Haven](https://polyhaven.com/license) [A16] | Free, CC0 | Original or contributor-donated HDRIs, textures, models; stylize PBR textures rather than import a photoreal environment wholesale. |

For test props, make a faceted gold coin, small ingot, treasure chest and sword in Blender or use existing kit props. A coin is a cylinder with a beveled edge, controlled metal/roughness and emblem; use one readable silhouette and one deliberately bright glint. Make a larger treasure visibly distinct from ordinary coin piles. Use an original drawn icon if needed. Source existing props from a pack with clear license, but do not spend an evening searching for a perfect coin when a simple authored one would take less time.

### 2.4 Audio and combat VFX

| Source | Price and license | Use / limitations |
|---|---|---|
| [Kenney Impact Sounds](https://kenney.nl/assets/impact-sounds), [RPG Audio](https://kenney.nl/assets/rpg-audio), [Interface Sounds](https://kenney.nl/assets/interface-sounds) [A17] | Free CC0 library | Quick audition for contact, handling, pickup and UI; check audio format/file contents on download; choose material-appropriate transients. |
| [Sonniss GDC 2026 and archive](https://gdc.sonniss.com/) / [license](https://sonniss.com/gdc-bundle-license/) [A18] | Free royalty-free synchronization license for game use, not CC0 | Rich foley, impacts, metallic textures and ambience. Archive is enormous; download a relevant subset if available. No standalone redistribution or AI training; archive license version applicable at download. |
| [Kenney Particle Pack](https://kenney.nl/assets/particle-pack) [A19] | Free CC0 | Particle textures for sparks, smoke and glints. Combine with Godot particle emitters/meshes; no finished combat effect assumed. |
| [Skulitom — Sword Slash Free Pixel FX](https://skulitom.itch.io/sword-slash-pixel-fx) [A20] | Free CC0 per listing | PNG sheet, JSON, Godot 4 SpriteFrames; three swings and impact spark. New small listing; confirm actual license and provenance before relying on it. Pixel/VFX palette mismatch possible. |
| [Tiny Pixel FX Pack Vol.1](https://yema7582.itch.io/tiny-pixel-fx-vol1) [A21] | Free / pay what you want; CC0 per listing | Creator reports deterministic Python-drawn effects; slash, hit, dust, pickup. Not independently audited; useful alternative to hand-drawn effect sheets. |

A better first pass is likely **native effects plus a few licensed samples**, not a large marketplace VFX package. In Godot, a world-space arc oriented to the actual attack vector, a brief hit spark at the contact point, dust near the feet, and a restrained enemy flash communicate much more than an omnidirectional explosion. Add a whiff cue distinct from confirmed contact, dodge sound and a distinct metallic pickup. Separate impact from windup audio. Use small randomized variations, headroom and voice limits. Do not use camera shake that hides the next threat. Keep anticipation and telegraph visible even when effects overlap.

### 2.5 Acquisition choices and budget

| Tier (proposal, not spending authorization) | Content | Outlay estimate |
|---|---|---:|
| Free diagnostic | One free humanoid, one licensed creature/animal, one free forest and ruin kit, native effects and CC0/royalty-free samples, Godot + Blender + Krita/Pixelorama | $0 before labor |
| Low-cost convenience | One paid directional pack, forest or dungeon source tier if editing is required, Aseprite if pixel workflow merits it | Roughly $20–50 |
| Production trial | One named Spine license only if cutout experiment supports it; paid source rigs or optional motion tool if needed | Separate approval; do not bundle into prototype budget |

Start with one humanoid, not the complete store library. Every acquired asset needs a manifest entry, license record, source archive and usage status. Many inexpensive packs prohibit raw redistribution, so do not put them in a public repository; check whether two collaborators need separate purchases/permission, even in a private project. Record exact provenance and segregate temporary assets. Free is not automatically unrestricted.

## 3. Character and animation production workflows

### 3.1 Why directions multiply work

A character is not a single illustration. It is a family of poses, facings, weapons, actions and visible state changes. For a simple illustration of scope, assume idle 4, walk 6, sword swing 8, dodge 6, and hurt 3 distinct poses per direction: 27 poses × 8 = 216 images, before revisions, equipment or other movement. Four views would be 108. A second unique attack adds 64 images at eight views. These are arithmetic examples, not required production frame counts. A rigid per-frame approach might also require walking with weapon drawn, running backward, strafing, special attacks, merchant gestures and reactions. Multiplying all 216 frames by every costume or weapon is avoidable, and is usually a poor use of a small team's time.

Direction resolution is distinct from simulation resolution: attack vectors may be continuous while the displayed facing is quantized to four or eight views. More visual views reduce apparent snapping but do not change gameplay hit geometry. Eight views should be tested, not promoted from P007 automatically. Use asymmetric weapon handedness deliberately: mirroring can put a sword, pouch or injury on the wrong side. For symmetrical creatures, five unique facings plus mirrored east/west diagonals may be acceptable (N, NE, E, SE, S and mirror three); for asymmetrical hero design, paint/render all eight or explicitly solve side-specific attachments.

| Strategy | Advantages | Costs / failure modes |
|---|---|---|
| 4-direction | Lowest initial art coverage; good for simple NPCs and very abstract characters. | Diagonal attacks can visually contradict hit direction; noticeable snapping in free-aim combat. |
| 8-direction | Good compromise; consistent views for camera-relative action. | Twice the nominal 4-view footprint; still discrete. Must test diagonal depth and transitions. |
| 16-direction | Smaller angle steps and smoother aim representation. | More texture data and QA; artist-driven authoring may be impractical. Only consider after 8-view test. |
| Multi-view cutout or layered rig | Parts interpolate within a view; swappable clothing and equipment. | Turn requires different drawings, layering/order changes and joint fixes. Not equivalent to arbitrary 3D rotation. |
| Continuous 3D animation baked offline | One motion can be sampled at any angle and several heights. | Source modeling/rigging work, texture memory and rendering; baked sheet itself remains discrete. |

### 3.2 Workflow analysis

**Traditional frame-by-frame.** Draw rough key poses and breakdowns, clean lines/colors, register the feet, then export PNG sequences. High expressive freedom, precise shape language, squash, exaggeration, foreshortening, smear frames and personality. Revising silhouette, weapon hand, cloth or contact pose across views can be expensive. Excellent for signature moves, portraits and carefully selected creatures, less compelling as the default for every generic enemy. Krita for larger painterly work; Aseprite/Pixelorama for pixel art. Children of Morta provides a direct warning about ambitious high-resolution, many-frame hand animation [C3].

**Reduced-frame / key-pose animation.** Draw anticipation, action/contact, follow-through, settle and idle as distinct readable poses, hold frames intentionally. Interpolate root motion, scale, subtle breath and cloth separately when appropriate. A 60 Hz gameplay simulation need not have 60 new drawings a second. Candidate sample timing for test only: anticipation several held frames, one clear contact frame, then recovery; gameplay parameters determine the actual duration. A 3–6 pose attack may read better than smooth generic interpolation, but too few poses may hide threat or feel static. Compare reduced and fuller sequences at actual screen size; do not lock frame count early.

**Skeletal/cutout 2D.** Divide character into head, torso, pelvis, limbs, cape, weapon, hands, optional mouth/eye states; paint overlap beyond joints. Define bones, pivot locations, draw order, IK if available, deformations and alternate silhouettes. Pose once per view family, animate transforms, reuse across proportion-compatible characters. Swap item attachment and palette independently. Export rendered frames for the simplest 3D-world integration, or use runtime 2D rig via SubViewport texture only after performance test. Problems: paper-doll stiffness, limb overlap, incorrect front/back depth, inconsistent foreshortening, repeated-looking NPCs. Remedy with alternate hand/face poses, replaceable drawings, deformable meshes, authored hit poses and view-specific corrections. Godot Skeleton2D or Spine can test this [T7–T9].

**Modular construction.** A base skeleton can support many characters whose proportions and joint locations are comparable. Build heads, clothing, bags, capes and weapon components as separate assets. Use a few body families (e.g., short/stocky, tall, quadruped) only when evidence justifies them. Reusing a humanoid idle is fine; giving a proud King and practical merchant identical posture and gait is not. Change silhouette/attitude, timing and a few signature gestures rather than reanimate everything. Avoid unlimited combinations, clipping and QA explosion. Weapon classes that play differently require different attack arcs, grips and motion, not merely a texture swap. Same-class weapons can share poses if reach, hand alignment and silhouette remain credible.

**Vector-based animation.** Design resolution-independent parts/curves, animate them in Synfig, Rive, Blender Grease Pencil or a 2D rig system; bake transparent frames or use a verified runtime. Strong for icons, graphic silhouettes, effects, portraits and deliberately stylized characters. Smooth vector interpolation alone does not solve view changes and can look too mechanical. Runtime vector rendering adds compatibility/performance risk. For GoldKing use vectors as a source medium, not a requirement that the world render SVG every frame.

**3D animation rendered as 2D.** Model a simplified stylized King with deliberate proportions, rig with reusable bones, animate clips, orient an orthographic capture camera to the game view, rotate the character or camera around the vertical axis, render RGBA PNGs, and build directional atlases. Stylize via limited ramp lighting, hand-painted materials, outlines, flat shading or painterly texture treatment. An original drawing defines the result, not the underlying rig. Re-render weapon swaps and animation retakes consistently; retain source files. Potential issues: initial modeling skill, robotic motion, ugly foreshortening, mismatched lighting, baked shadow conflicts, texture size, visual popping across angle changes and manual touchups that are lost on re-render. The Dead Cells and Hades cases support feasibility [C1–C2], not an automatic recommendation to switch to runtime 3D characters. Final in-game visual remains a 2D image in 3D space under the approved presentation.

**Hybrid drawn + 3D reference.** Render a simple rig as a pose, depth and hand-placement guide; draw key poses or all selected frames over it on separate layers. Use renders for generic movement and custom drawn heads/hands/cloth/contact silhouettes where expression matters. Another possibility: paint original textures on simple volumetric forms; add 2D accents after bake. This takes longer than accepting unedited renders but can avoid the sterile stock-model look. Retain corrections as separate layers or regenerate them from stable inputs; compare repeatability. Use 3D merely as a reference if the final authored drawings should be wholly 2D.

**Mocap as reference or editable motion.** Record one's own motion with a phone, extract posing cues manually or with a markerless tracking tool, import FBX/BVH into Blender, retarget and adjust timing, hands, arcs, anticipation and foot contact. Conventional filmed reference costs nothing beyond setup and is often sufficient. Mixamo and CC0 animation libraries offer ready motion. Video-to-motion is imperfect for spinning, occluded limbs, weapon gripping, contact and exaggerated proportions; combat is not naturalistic motion capture without editing. Use safe mimed movements, not real weapon stunts. Quadrupeds often require a separate rig and authored motion. Distinguish mocap inference from generative motion; licenses and upload privacy vary.

**Procedural/code-assisted animation.** Root bob, facing, breathing, cape sway, ear twitch, aim offsets, anticipation scaling, hit squash, additive recoil and gold pouch swing can be deterministic animation tracks or shaders. Good for low-cost variation layered on authored poses. Avoid distorting hit boundaries, obscuring tells or generating every combat pose algorithmically. Godot AnimationPlayer can orchestrate gameplay presentation; avoid making frame events the sole owner of damage logic. Reusable math-driven tooling is not generative AI image art.

### 3.3 Recommended capture/atlas experiment (not final architecture)

```text
Original design sheet + scale reference
       ↓
Blender rig / cutout source / drawn timeline
       ↓
Named actions + authored timing & contact markers
       ↓
Directional renders / PNG sequence + stable pivots
       ↓
Deterministic packer + JSON manifest + validation
       ↓
Godot SpriteFrames / AnimationPlayer visual adapter
       ↓
In-game playback test at current camera, light and movement speeds
       ↓
Record changes and rerun export from source
```

For Blender specifically:

1. Use a consistent source scale (meters), origin at ground contact, forward axis convention, neutral skeleton and named actions. Normalize clip length and separate in-place locomotion from root motion. Create editable rig/socket for weapon attachment. Save a reference rig and body proportions; test one animation before buying/building a library.
2. Use a transparent film background and orthographic capture camera as an approximation to the controlled game view (test it against P001's perspective camera at near/far positions). Start by matching the existing 52° downward angle rather than choosing an arbitrary isometric view. Camera-relative direction labels must be verified in engine, including N/S and handedness. For a static camera and pitch, rotate a character about vertical axis with fixed lighting for consistent world-facing light; if deliberately rotating the camera, preserve intended lighting. Record orientation and lighting contract. Avoid double-tilting sprites: a full-facing quad showing a pre-elevated image and a Y-axis upright billboard can produce different apparent projection. Compare both on-screen against contact points.
3. Render each action at chosen sample frames in 4/8 views. Keep consistent camera crop/pivot; never independently center each cropped frame without storing offsets. Disable motion blur for initial readability; decide pixel art nearest-neighbor/no-AA vs high-resolution antialiased rendering only after style test. Use sufficient padding for swords and effects. Separate ground shadows and optional weapon/VFX layers. For a high-res drawn look, try 128/256 px samples as experimental resolutions, not targets. Inspect both screen size and zoomed captures.
4. Write a simple Blender Python script iterating actions/directions/frames, or trial a sprite add-on. Export RGBA PNG sequences and manifest; use Aseprite CLI or Pillow-based deterministic packing. Prefer fixed grid first; use `AtlasTexture` rectangles with offsets for trimmed sheets if/when memory warrants it. Add gutters to avoid texture bleeding. Export optional normal/mask layers only if renderer tests show benefit; `AnimatedSprite3D` does not magically inherit a separate 2D normal map—custom spatial material or mesh shader work may be needed.
5. Import and build a `SpriteFrames` resource per character or compatible family. Store generated output separately from sources. A simple editor script can validate frame count, required states, nonzero duration, pivot consistency, missing directions and asset license ID. Use source hashes and tool versions; don't make a full asset database/editor plugin before repetitive work proves it valuable.

**Memory reality:** 216 uncompressed RGBA frames at 128×128 occupy roughly 13.5 MiB of raw pixels; at 256×256 roughly 54 MiB, before mipmaps, atlas padding, compression or duplicated variations. This is a conditional calculation, not a Godot VRAM measurement. PNG download size is not GPU memory. Trim, atlas, avoid per-character copies of identical clips, use appropriate texture import compression/filtering and profile actual target devices. Baked modular equipment variants still multiply textures if each complete outfit is rendered; choose limited outfit sets or export separate socket/overlay layers, testing overlap and depth.

### 3.4 Godot visual integration

Official Godot `AnimatedSprite3D` and `SpriteFrames` support frame animations in a 3D world [T1]; `SpriteBase3D` exposes billboard and alpha settings [T2]. Keep the current gameplay scene's collisions and camera stable for the first A/B. Proposed replaceable visual child under CharacterBody3D, not a new combat controller:

```text
CharacterBody3D                 # authoritative movement and collision
  CollisionShape3D
  VisualRoot (Node3D)
    AnimatedSprite3D             # animation + facing only
    GroundShadow (optional)
    EquipmentVisual (optional)
  AttackOrigin / effect anchor   # test against actual hit geometry
```

Use named states `idle`, `move`, `attack`, `dodge`, `hurt` and creature states `notice`, `anticipate`, `retreat`; names are illustrative, not code architecture approval. A visual resolver receives state, movement direction, aim/facing direction, playback progress and a known world-space contact anchor. Attack direction can differ from movement when testing target focus or direct directional input. Project the direction into the camera-relative ground basis before selecting an animation sector. Hold last valid direction during neutral input; test sector hysteresis to reduce twitch. Lock or allow changes during attack based on tested combat rules, not because a sprite asset is inconvenient. Try backward/strafe cycles when opponent-facing movement is independent of aim. If unavailable, explicitly mark visual mismatch as a test limitation; don't let artwork decide targeting behavior.

Use hit geometry in world space. Test a swing towards a target in every direction, movement during windup, and changes to attack/dodge timing. The sprite and VFX must tell the truth; attack visual frames should line up with the authoritative hit window rather than determine it accidentally. In debug builds draw the actual arc and expected contact point; run existing regressions. Alpha scissor/hash can help depth sorting but affect edge quality; blend can create sorting problems in foliage. Compare alpha, depth and shadow behavior with current Mobile renderer, not just editor screenshots. Consider a simple projected blob/shadow rather than a thin billboard silhouette shadow. Test unshaded vs scene-lit and do not bake hard directional shadows twice. If fixed camera zoom or cinematic pitch changes expose flatness, establish whether a separate portrait/cinematic solution suffices rather than adding 16 views everywhere.

A live cutout experiment can use `Skeleton2D` in a transparent `SubViewport`, then apply its `ViewportTexture` to a Sprite3D/quad [T7, T8]. This allows runtime rig changes while preserving 2D presentation, but introduces render-target memory, per-actor updates, filtering, sorting and export concerns. Bake sprites for the baseline; profile a group of creatures/NPCs before adopting live viewports. A plugin runtime working on a desktop editor is not proof of web/console/export compatibility.

## 4. Environment asset production

### 4.1 Build a small visual vocabulary, not a catalog of unique objects

For a controlled elevated camera, prioritize silhouettes from the actual angle, walkable surfaces, landmarks, occlusion and material consistency. Flat-color and low-poly forms can be compelling with good light and composition; high polygon counts are not the main path to beauty. The original Tunic designer described early flat-color low-poly prototypes with lighting creating depth [C6]. GoldKing should not imitate Tunic's visual style, but can exploit the same leverage.

**Proposed waystation test kit (rough scope, not an approved FIP asset roster):** 3–4 ground/road shapes, 3 wall/arch/pillar modules plus broken variants, 3 tree forms, 2 bushes, 2 rocks, 1 fence, 1 wagon/handcart, 2–3 crate/sack/merchant props, one camp canopy/fire, one gold and one special treasure. Approximately 20–25 unique meshes/assemblies, depending on counting. Build two compositions from the same source library: an open woodland road with a readable detour and a partially reclaimed stone waystation. Show one scene change (stall or hoard) to test homecoming. The final kingdom, species and Sunseed look are unresolved.

| Production technique | Application | Risks and controls |
|---|---|---|
| Modular low-poly architecture | Shared grid, compatible pivots, snapping pieces, arches, stairs, damaged edges and decals. | Repetition and seams. Add asymmetry, clusters and landmark-specific ornament; maintain consistent scale. |
| Reusable terrain | Hand-sculpt road bends, banks, slopes and stone platforms; reusable cliff profiles and ground textures. | Perfect tile repetition and confusing collision. Author traversable paths and simplify colliders. |
| Geometry Nodes/procedural modeling | Parameterized rock variants, broken stones, leaf clusters, fence segments and debris scatter. Bake/export approved results. | Authoring tools can exceed hand-modeling cost; apply only to repeated tasks. Avoid accidental scene-generation scope. |
| Palette/texture atlas | Shared stone/wood/cloth/leaf palette, a few trim strips, UV variations; materials with editable tints. | Overly uniform look, UV bleeding, poor mipmaps. Introduce local accent decals and deliberate wear. |
| Kitbashing | Start from CC0 modules, alter scale, silhouettes, material and ornament to unify the kit. | Mismatched art style, proportions, license terms or repeated recognizable store assets. Reauthor signature architecture. |
| Hand-painted textures | Paint large readable hue/value shifts and story-specific markings, not tiny detail invisible at camera distance. | Too much work in hidden surfaces; closeups may expose low detail. Establish target shot sizes. |
| Shader variety | Vertex color blend, wind on vegetation, world-position noise, palette tint, damp/worn surface variation. | Shader feature cost and Mobile/Compatibility differences. Profile before layering complex effects. |
| Instancing | MultiMesh for noninteractive repeated grass, rubble and foliage [T11]. | Shared bounding/culling granularity; batch by area, not entire world. Interactive items retain separate scenes. |

Blender Geometry Nodes are official procedural asset tooling [T10]. Use reproducible seeds and save generated mesh output; realize instances or apply modifiers before exporting if necessary. GLB/glTF is preferred for engine delivery; Blender-native source remains editable. Godot can import `.blend` via Blender's glTF exporter, but explicit GLB is a cleaner deterministic handoff when contributors have different editor versions [T3]. Export supported materials; bake or recreate custom Blender shaders in Godot. Use triangulation, UVs, sensible normals, negative-scale checks, simple collision and origins. Do not assume visual meshes should be the colliders. Build a test scene in the actual renderer; inspect shadows, transparent vegetation and texture sampling.

### 4.2 Fixed camera composition principles

- Spend detail on silhouettes, roofs, tops of props, road edges and landmarks visible from above. Model unseen backs only to the extent camera shifts, shadows or future use require.
- Use small foreground occluders carefully; fade or hide obstructing foliage only when it materially improves readability. Avoid hiding enemy windup behind a wall. A controlled perspective is not a license to make unseen passages unfair.
- Establish three value bands (background, traversable ground, actors/interactive objects) through actual in-game grayscale checks. Avoid letting scenery highlights compete with every coin.
- Gold's desirability is thematic: retain warmth, glint, tangible heft and a distinct sound. Use a restrained environment palette so treasure can command attention, not so everything is dull. Environmental wealth should communicate commerce and craft, not just generic fantasy rubble.
- The kingdom still functions after exile. Use maintained road modules and active trade props alongside old ruins, not a uniformly decaying world. Folklore-specific symbols, altered thresholds, ecological motifs and authored landmarks can distinguish regions without a new asset library every mile. Keep names, symbols and lore proposed until reviewed.
- Use unique hero assets where they reinforce multiple pillars: the Sunseed candidate may be one, as it joins visual treasure attraction, ecology and myth. A Glimmer design can signal scavenging/protection without a generic monster silhouette. Neither appearance is canon.

## 5. Tools and technology comparison

Pricing is a snapshot; verify at purchase and review seats/terms. Learning and integration levels below are qualitative judgments for a drawing/software-engineering team, not measured vendor claims. For FIP, prefer tools already available or with portable exports over runtime dependencies. Source formats and runtime formats differ.

| Tool (official source) | Price/license and maintenance | Output / Godot fit | Learning / recommendation |
|---|---|---|---|
| [Blender](https://www.blender.org/about/license/) [T4] | Free GPL; artwork output not subject to Blender's GPL merely by use. Active project and manuals. | Blend, GLB/glTF, FBX, PNG sequences; Python CLI, rigging, Geometry Nodes, Grease Pencil. Excellent offline character/env tool. | Medium–high; strongest investment candidate for dual 3D environments + sprite rendering. |
| [Krita](https://krita.org/en/about/license/) / [animation export](https://docs.krita.org/en/reference_manual/render_animation.html) [T5] | Free GPLv3; optional paid store distribution; active updates. | KRA layered source, PNG sequences; excellent for original design, hand-drawn animation, painterly textures. | Low–medium for experienced illustrator; no runtime dependency. |
| [Aseprite](https://www.aseprite.com/faq/) / [CLI](https://aseprite.org/docs/cli/) [T6] | $19.99 official minimum; proprietary distribution EULA, not current GPL. Active product. | `.aseprite`, PNG/JSON sheets, frame tags, CLI, pixel-art workflow. | Low–medium; buy only if style/template workflow benefits. |
| [Pixelorama](https://pixelorama.org/) / [releases](https://github.com/Orama-Interactive/Pixelorama/releases) [T12] | Free MIT; active releases and contributors; optional paid store edition. | Sprite sheets, project source, animation; Godot-built editor but exports still require usual asset import. | Low–medium; strongest free pixel editor to try first. |
| [LibreSprite](https://github.com/LibreSprite/LibreSprite) / [releases](https://github.com/LibreSprite/LibreSprite/releases) [T13] | Free GPLv2-derived fork; release repository exists, not necessarily abandoned; smaller independent ecosystem. | Pixel art animation; check export/import parity with current Aseprite features. | Low–medium; fallback, not interchangeable with modern Aseprite. |
| [Spine](https://esotericsoftware.com/spine-purchase) / [Godot runtime](https://us.esotericsoftware.com/spine-godot) [T9] | Essential $69 sale ($99 regular), Professional $379 sale ($449 regular); named user; current threshold/Enterprise rules include revenue and funding. Trial available; no save/export in trial. Proprietary editor/runtime license. Active official Godot integration. | PNG/image/atlas export, JSON/binary rig data; GDExtension or engine integration, version matching necessary. Pro includes meshes/IK; Essential lacks them. | Medium–high; trial first; do not pay before comparison or assume two seats covered. |
| [DragonBones](https://github.com/DragonBones) [T14] | Historical free ecosystem, repos and Godot fork exist; current supported desktop editor, release cadence and end-to-end support not verified. License varies per component. | Historically skeletal JSON/atlas; Godot runtime must be verified by target version. | Deprioritize; uncertain maintenance is a real cost. Not proven discontinued across all forks. |
| [Synfig](https://github.com/synfig/synfig/) [T15] | Free GPLv3; active repository. | Vector and bitmap 2D timelines; raster frame exports for engine. | Medium; candidate for graphic cutout/FX rather than game-specific runtime. |
| [Rive](https://rive.app/pricing) / [runtime docs](https://github.com/rive-app/help-center/blob/master/runtimes/overview.md) [T16] | Free editor tier and changing paid export/service options; current numerical plan price not independently confirmed; active. | `.riv` runtime files; first-party Godot runtime support not established in checked docs. Bake outputs where supported. | Medium; UI/interactive vector research, not core gameplay character choice yet. |
| [Godot native](https://docs.godotengine.org/en/stable/classes/class_animatedsprite3d.html) [T1,T7,T8] | Free MIT engine; current project version documented in prototype log. | SpriteFrames, AnimationPlayer, Skeleton2D, SubViewport, shaders, particles, AudioStreamPlayer3D, native import; no new dependencies. | Low–medium for existing engineer; default integration baseline. |
| [Mixamo](https://helpx.adobe.com/creative-cloud/faq/mixamo-faq.html) [T17] | Free Adobe ID, commercial game use royalty-free; raw asset redistribution restricted. Current service available, humanoid-only. | FBX rigs and clips into Blender for retarget/render; not a sprite exporter. | Low for samples, medium for retarget/cleanup; no quadruped support. |
| [Cascadeur](https://cascadeur.com/plans) [T18] | Free noncommercial, native `.casc` only; paid Indie/Pro export, restricted Indie eligibility; recurring/annual/perpetual-version terms; current exact price not verified. | Autoposing, physics-assisted cleanup; paid exports FBX/GLB/other per plan. | Medium–high; useful later if Blender motion authoring is actual bottleneck. |
| [Blender SpriteBatchRender](https://github.com/pekkavaa/SpriteBatchRender) / [blender-spritesheet](https://github.com/bgivenb/blender-spritesheet) [T19] | Public repositories; confirm code license and current Blender version before integrating. | Multi-angle render to PNG/sheets; useful reference for deterministic script. | Low–medium to evaluate; avoid relying on unsupported legacy code. |
| [EightWay Sprite Renderer](https://pixelturn.itch.io/eightway-sprite-renderer/devlog/1676959/eightway-sprite-renderer-10-is-out-blender-characters-to-8-direction-sprites-godot-spriteframes) [T20] | Recent creator listing; exact price/license not verified. | Advertises 4/8/16 views and Godot SpriteFrames; untested. | Experimental convenience option; compare to a small local script. |
| [Audacity](https://www.audacityteam.org/faq/) [T21] | Free GPL, maintained. | Trim, fade, EQ, layer sounds; WAV/OGG exports. | Low–medium; default audio cleanup. |
| [Effekseer for Godot 4](https://github.com/effekseer/EffekseerForGodot4) / [releases](https://github.com/effekseer/EffekseerForGodot4/releases) [T22] | Public plugin; check exact license and version/export binaries before adopting; active releases visible. | Dedicated effects editor/runtime; version-specific Godot plugin. | Medium; defer until native GPU particles/mesh shader effects are limiting. |

Additional tools worth knowing but not evaluated in depth: Inkscape (vector source art), OpenToonz (frame-by-frame/cutout production), Pencil2D (simple drawn animation), GIMP (raster processing), Material Maker (Godot-based procedural materials), ArmorPaint (3D painting), TexturePacker (commercial atlas automation), and sfxr/Bfxr (synthetic game sounds). These are leads, not recommendations based on verified current pricing or maintenance. A small Python/Pillow packer or Aseprite CLI may already meet all atlas needs; use Godot's import settings and existing built-in tools first. No new tool solely because its feature list is attractive.

## 6. Indie developer case studies — documented methods

The following are firsthand or direct developer accounts, not reverse engineering from screenshots. Team size, budget and camera/genre differences limit transferability.

| Game / evidence | Documented method | Practical lesson for GoldKing |
|---|---|---|
| **Dead Cells — Motion Twin**. Thomas Vasseur's [first-person 2018 art production breakdown](https://www.gamedeveloper.com/production/art-design-deep-dive-using-a-3d-pipeline-for-2d-animation-in-i-dead-cells-i-) [C1]; [weapon feel interview](https://www.gamedeveloper.com/design/designing-each-of-the-50-weapons-in-i-dead-cells-i-to-feel-distinctive). | 3D modeling/rigging and cel-shaded low-resolution renders supported rapid revisions and reuse of assets for new monsters. Artist discusses pixel flicker as a limitation. Weapon timing and animation were central to feel. | Strong precedent for reusable source animation and selective stylization. Side-view reduces directions compared with GoldKing; do not extrapolate their speed claims or frame counts. |
| **Hades — Supergiant Games**. [Studio art video](https://www.youtube.com/watch?v=cYJ6d1ifSqA), [art team interview](https://mcvuk.com/business-news/behind-the-art-of-hades-we-value-artistic-integrity-and-excellence-in-artistic-craft-at-supergiant-however-were-first-and-foremost-a-game-design-lead-team/), [developer explanation on Steam](https://steamcommunity.com/app/1145360/discussions/0/1738883810796606862/) [C2]. | Hand-painted concept art translated into modeled/rigged 3D characters; many angles of rendered animation supplied the original game's 2D engine. Environment art mainly hand-painted 2D, unlike GoldKing. | Perhaps the most relevant directional-rendering example. Maintain artistic direction upstream of technical pipeline. Supergiant's resources and very large rendered-frame volume are not a two-person budget benchmark. |
| **Children of Morta — Dead Mage**. [Studio postmortem](https://www.gamedeveloper.com/design/postmortem-children-of-morta) [C3]. | Team underestimated the cost of detailed pixel art with smooth hand-drawn motion. More weapon variations required considerable redrawing; custom tooling and rendering were valuable. | Pixel art does not mean cheap. Scope animation detail and weapon families early; measure the cost of a revision, not just initial drawings. |
| **Cult of the Lamb — Massive Monster**. [Creative director Julian Wilton, ACMI interview](https://www.acmi.net.au/stories-and-ideas/making-games-julian-wilton-massive-monster/), [Spine developer testimonial](https://en.esotericsoftware.com/spine-showcase) [C4]. | Wilton describes drawn 2D assets arranged in 3D space, with shaders contributing to dimensional presentation. Studio credits Spine for expressive character animations. | A good example of using existing drawing skills with 3D presentation and effects. No inference that it uses fully modeled 3D surroundings exactly like GoldKing or that every character has eight views. |
| **Don't Starve / Klei**. [GDC 2D Animation at Klei](https://gdcvault.com/play/1020949/2D-Animation-at-Klei), [Klei developer explanation of symbol builds](https://gamedev.stackexchange.com/questions/44319/what-animation-technique-is-used-in-dont-starve?noredirect=1), [official mod-tool pipeline forum](https://kleiforums.com/forums/topic/27247-new-asset-tools-animations-textures-sounds-and-layouts/) [C5]. | Symbol-based animation, multiple part views, reusable builds, costume/color swaps and exporter scripts. | Multi-view 2D rigs are viable for asymmetric parts and equipment, but custom tooling took engineering effort. Adopt the design principle, not obsolete Flash tooling. |
| **Tunic — Andrew Shouldice and collaborators**. [Designer interview](https://www.thexboxhub.com/the-tunic-interview-an-exclusive-chat-with-polymath-designer-andrew-shouldice/), [team interview](https://www.gamedeveloper.com/design/designing-content-for-no-one-an-interview-with-the-team-behind-tunic) [C6]. | Designer describes early simple low-poly, flat-color assets using light to convey depth. Authored exploration and secrets are fundamental to the game. | Spend environment effort on readable geography, lighting and intentional discovery rather than detailed unique geometry. No claim of specific procedural or kitbashing pipeline. |
| **Hades II — contrast case**. [DigiPen interview with graphics programmer](https://www.digipen.edu/showcase/news/hades-2-graphic-programmer) [C7]. | Sequel shifted characters to real-time 3D and required experimentation to preserve painted visual cohesion and recreate effects. | A future pipeline migration is possible but expensive; not evidence GoldKing should abandon approved 2D characters. Distinguish sequel from original. |

Across these examples, the recurring leverage is reusable *source* assets, explicit artistic direction, selective expensive motion, and tools that make revisions easier. Commercial success does not establish that any pipeline caused success. The lesson is to test an appropriately small derivative method rather than replicate a studio's entire technology stack.

## 7. Emerging production techniques and generative AI

### 7.1 Classify by actual contribution

| Technique | Potential practical value | Main limitations | Proposed status |
|---|---|---|---|
| Original drawing + filmed/3D pose reference | Strong human authorship, anatomy and style; inexpensive | Artist still needs to make decisions/draw | Preferred baseline |
| Deterministic procedural modeling, atlas packing, color conversion, retargeting, validation | Reproducible, editable, fast revisions, no image-model training concerns | Upfront tooling and debugging | Strong Recommendation when repetition is proven |
| AI-assisted pose solving / motion capture | Faster rough motion from owned footage, editable bones | Tracking errors, uploads, license/plan, contact cleanup | Experimental |
| Generative concept references | Rapid alternatives in private exploration | Can anchor design to derivative generic aesthetics; provenance, licensing, upload policy | Optional private research after team agreement; retain original concept ownership |
| Generated sprite images/directional animations | Very fast first draft, particularly pixel art tools | Identity/handedness drift, foot pivots, timing, editability, unusable transitions, recurring fees | Experimental, not baseline |
| Generated textures | Rough material exploration and variation | Tile seams, poor maps, baked lighting, inconsistent visual language, rights | Compare to painted palette/CC0 textures; not first-line |
| Generated 3D meshes | Fast shape exploration or non-signature props | Topology, rig/UV, normals, scale, collision, material count, occlusion, rights | Sandbox test only; compare to kitbash/modeling |
| Text-to-motion | Fast motion ideation | Fine grip, timing, body contact, semantic fidelity and dataset uncertainty | Low priority; actual authored/CC0 motion baseline first |
| AI cleanup/upscaling/background removal | Possible repetitive labor reduction | Edge damage, hallucinated details, source rights, output disclosure ambiguity | Compare to deterministic masks/filters; log use |
| Runtime live generation | Potential dynamic content | Cost, latency, unpredictable output, safeguards, platform rules, scope | Defer; no identified GoldKing need |

### 7.2 Specific tool evidence and commercial constraints

| Tool / source | Verified vendor claims and costs | Production concerns and test use |
|---|---|---|
| [Adobe Firefly FAQ](https://helpx.adobe.com/firefly/web/get-started/learn-the-basics/adobe-firefly-faq.html) [AI1] | Adobe says its own current Firefly models use licensed material (including Adobe Stock) and public-domain content, and non-beta output may be used commercially; free/paid credit options, exact current prices not verified. | Vendor claim, not independent proof; partner models may differ. Better-documented training categories than many tools, not guaranteed copyright ownership or zero legal risk. Reference/textures only if agreed. |
| [PixelLab](https://www.pixellab.ai/) / [terms](https://www.pixellab.ai/termsofservice) / [FAQ](https://www.pixellab.ai/docs/faq) [AI2] | Cloud sprite generation, directional variants, animation, Aseprite integration, API; subscription/limited trials; numerical price not verified. Terms allow output use except training other models without permission; user bears infringement responsibility. FAQ states inputs/outputs not used to train and storage exceptions. | No comprehensive source-training dataset audit established by inspected pages. Pixel art only; first-pose success not consistent eight-view animation. Compare a revision and a second weapon after cleanup. API only for programmatic use under terms. |
| [Meshy pricing](https://www.meshy.ai/pricing) / [terms](https://www.meshy.ai/terms-of-use) / [output ownership](https://help.meshy.ai/en/articles/10137554-what-is-the-ownership-of-the-generated-models) [AI3] | Free output under CC BY 4.0 per provider, with attribution; paid plans private output rights subject to input rights/terms. Exact plan prices/credit costs change; no amount asserted here. | Provider contract cannot guarantee third-party rights. Training dataset transparency not established; check uploaded-data consent and public community terms. Retopology/UV and import work may outweigh simple original prop modeling. |
| [Rokoko Vision](https://www.rokoko.com/products/vision) / [pricing](https://www.rokoko.com/pricing) [AI4] | Video-to-motion; free starter limited AI capture, FBX export; Studio can refine; paid options. | Record owned footage; compare manual pose reference. Track jitter, sliding, turn/hand grip and cleanup. Commercial/privacy specifics of chosen plan to confirm before release. |
| [DeepMotion Animate 3D](https://www.deepmotion.com/pricing-animate3d) / [FAQ](https://deepmotion.com/faq) [AI5] | Video-to-motion and SayMotion text/video motion, FBX/BVH/GLB output per workflow, free/paid plans with commercial permissions tier-dependent. | Do not presume free credits grant release rights. Review plan, retention/privacy and actor consent. Weapon contacts still need human correction. |
| [Cascadeur](https://cascadeur.com/plans) [T18] | AI-assisted autoposing/physics tools, paid export and commercial eligibility restrictions. | More editable than image generation; still require an animation expert's judgment; test against Blender keyframes. |

For audio, prefer owned foley, CC0 or licensed libraries and deterministic synthesis. Generative audio is not necessary for current problems and would introduce separate provenance issues, including voices, music rights and disclosure. No cloning actor voices. For repetitive processing, deterministic cropping, alpha masks, palette reduction and atlas scripts are often sufficient.

### 7.3 Rights, audience trust and release policy considerations

- [Steamworks Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey) [AI6] distinguishes AI-assisted content shipped to/consumed by players (pre-generated) from generation during play (live-generated, additional safeguards). Read actual submission rules again at release. Purely discarded private experiments are different from shipped output; do not assume prototype provenance vanishes if you trace, reuse, market or distribute that work. Do not claim a game is AI-free if the evidence cannot support it.
- [U.S. Copyright Office report Part 2 summary](https://www.copyright.gov/newsnet/2025/1060.html) [AI7] distinguishes human-authored expressive elements from purely generated material; AI assistance does not automatically bar copyright protection, but mere permission to use an output does not create copyright or prove noninfringement. Other jurisdictions may differ. Seek legal advice for material commercial risks.
- Training transparency, provider license, copyrightability, attribution, input rights, confidentiality and audience acceptance are different questions. A provider's commercial-use allowance does not guarantee ownership or that a player will accept the method. A CC0 badge on a generated asset cannot waive someone else's rights. A no-generative-AI label on an itch listing is a creator declaration, not an independently verified audit.
- The project has a separate AI backlash research discussion. This report does not purport to quantify player sentiment or incorporate a completed sentiment study. Treat audience trust as a decision dimension; run that research before approving any release-AI policy. Independently commissioned original artwork, licensed conventional assets and procedural automation are viable alternatives.

**Proposed gate:** no generated visuals/audio in shipping or public marketing builds unless explicitly approved with provenance, rights, human contribution and disclosure review. Private prototype candidates should live in separate tracked folders, clearly labeled, with a replacement plan. A decision to use AI-assisted motion tracking, an image generator or code generation should be recorded separately rather than lumping all of them into one policy. No AI-first default is warranted by the evidence.

## 8. Comparative evaluation matrices

The ratings below are reasoned qualitative assessments of these workflows under GoldKing's constraints, not measured benchmarks or votes. Assume eight-direction sprites, a controlled camera, two developers, original style still unresolved, and an editable source requirement for production. L/M/H = low/medium/high; for effort/cost/risk low is favorable, for capability high is favorable. An asterisk indicates a condition that substantially changes the rating.

### 8.1 Cost, speed and expertise

| Workflow | Upfront software | Ongoing cost | Learning / expertise | First usable asset | Revision effort |
|---|---|---|---|---|---|
| Stock sprite packs | L ($0–10 typical shortlist) | L per pack; cumulative | L: import, timing | Fastest when clips fit | H if no source and a new pose/weapon needed |
| Full hand-drawn | L ($0–20) | L software; H labor | H animation craft | Slow | H, especially multi-view or costume revision |
| Reduced-frame hand-drawn | L | L software; M/H labor | M/H posing/timing | Moderate | M/H across views; fewer drawings |
| 2D cutout/rig | L native; M/H Spine | L after seat if license eligible; M labor | M/H rig and pose skill | Moderate; setup first | L/M for compatible variants; H for new viewpoints |
| 3D rig → sprites | L Blender | L software; M labor/render | H modeling, rigging, animation | Slow for original rig; fast with stock rig | L/M after setup; re-render and QA required |
| Hybrid draw-over | L Blender/Krita | L software; M/H labor | H combined skill | Moderate–slow | M/H if touchups are frame-specific |
| Mocap + 3D rig | L–M subscription | L/M; capture/edit | M/H retargeting and cleanup | Fast rough clip; slower polished | M, editable bones |
| Generative sprites | L trial/subscription | M recurring/credits + correction | L first result; M/H clean-up | Fast draft, unknown usable time | M/H; drift and regeneration |
| Generated 3D prop + cleanup | L–M subscription | M credits + cleanup | M/H topology/material expertise | Fast draft, unknown usable time | M/H, often remake/rework |

### 8.2 Artistic and technical quality potential

| Workflow | Artistic control | Directional consistency | Animation expression | Combat readability | Godot fit | Reuse / scale | Provenance risk |
|---|---|---|---|---|---|---|---|
| Stock sprites | L/M | H if true 8-view pack | M, fixed | M–H when coverage fits | H | L/M | L/M with clear license, declaration and team rights |
| Full hand-drawn | H | M/H with skilled artist | H | H if timing correct | H (PNG) | L at 8 views | L original work |
| Reduced-frame drawn | H | M/H | H if strong poses | H, possible coarse transitions | H | M | L |
| 2D cutout/rig | H within style | M; separate drawings/views | M/H with bespoke corrections | M/H | H baked; M live | H in compatible family | L if original parts and verified runtime |
| 3D rig → sprites | H upstream | H geometrically | M/H with stylized animation | H after timing/pose review | H baked | H for compatible motions, variants | L/M depending on source rigs and clips |
| Hybrid draw-over | H | H pose geometry | H | H | H baked | M; touchup burden | L/M depending on source |
| Mocap-assisted | M/H editable | H geometrically | M without exaggeration | M/H after cleanup | H baked/GLB | H compatible rig | L/M for owned footage and clear provider terms |
| Generative sprites | L/M revision control | Uncertain; test | Variable | Uncertain; test | H PNG import; M semantics | Uncertain | H without evidence/approval |
| Generated 3D prop | M after repair | H view geometry if mesh valid | N/A static prop | M; often unoptimized | M after repair | Uncertain | H without evidence/approval |

**Interpretation:** Stock sprites clearly win the *first usable gameplay proxy* problem. Neither 3D baking nor cutout animation automatically wins production; they move costs upstream and make subsequent edits/variants potentially cheaper. Full hand-drawn art offers the most direct control but may be a poor universal solution given eight facings and meaningful weapon differentiation. A generated image that looks good in a thumbnail is not a usable animation. Compare against actual high-quality, licensed stock and original artwork, not just gray boxes.

### 8.3 Time and amortization model

Initial planning timeboxes (not measured production times or commitments):

| Task | Timebox suggestion | What counts as finished |
|---|---|---|
| Acquire/integrate a stock humanoid + one target | One working day | In-game idle/move/attack/dodge/hurt or explicit missing-state list, aligned pivots, license manifest |
| Basic stock forest/waystation and sounds | One to two working days | Two contrasting compositions or one test area, collisions, audio/FX, screenshots at game camera |
| Reduced-frame drawn comparison | One to two focused working days | Same 3 actions and 4 directions as other methods, rough but legible |
| 2D cutout comparison | One to two focused working days | Same design and actions; record rig/view setup separately |
| 3D-to-2D stock rig comparison | One to two focused working days | Same actions, render and import; a stock rig tests mechanics of pipeline, not final style |
| Original 3D character rig | Separate capped follow-up, several days or more depending on modeling experience | Acceptable silhouette matching design sheet, usable source rig and rerenderable clips |

Do not penalize a method for its planned setup alone; measure initial and marginal time separately. A simple break-even model is useful: total labor = setup + number of comparable asset units × measured marginal labor + revisions + integration + QA. For illustration only, if one method takes 16 additional setup hours but saves 2 hours per comparable clip family, break-even is 8 families before added QA costs. Use observed time for both methods before committing. Define the unit (same action set, direction count, quality bar, and number of variants), otherwise the estimate is meaningless. A stock rig that differs substantially from the desired King is not an apples-to-apples comparison to an original drawing; use a matched silhouette before making a commercial decision.

## 9. Recommended practical experiments

All experiments are proposals. No prototype ID assigned; the creative director may approve, defer or merge them into the FIP planning process. The asset investigation should not supersede current combat-controls research. Use a fixed test arena, actual current camera and renderer, same movement speed, equivalent action timings, and identical combat inputs/hit geometry when testing visuals. Record time spent learning, creating, editing, exporting, fixing, and integrating separately. No test should become a full production pipeline project.

### E1 — Minimum evaluable presentation: stock assets vs current placeholder

**Primary question:** Do better attack, dodge and enemy motion cues remove the presentation ambiguity recorded in P007 without changing combat rules?

- Baseline A: existing P007 presentation; B: one licensed eight-direction humanoid, one creature/enemy visual, grounded attack arc, contact feedback and dodge pose. Use RGS_Dev and SmallScaleInt as candidate pretests; select one with the correct angle. Add audio as a separate comparison if visual and audio effects need attribution.
- Test: approach, circle, retreat while facing opponent, attack diagonal, evade enemy windup, hit/whiff. Check all facing sectors and both focus/free-aim inputs where existing experiment supports them. Fixed simulation timings and attack areas.
- Collect: wrong-facing/misread attack count, successful recognition of windup vs contact, erroneous dodge timing, first-time player explanation, perceived control/readability/dodge feel separately; record visual issues and source pack limitations. Use Quon/Jason and a few fresh players where feasible; counterbalance order. Do not present small samples as statistical proof.
- Advance if: attack direction and warning/contact are consistently understandable, no regressions, players can distinguish evade from move and hit from whiff, and the assets can be changed without altering gameplay. If improved art does not resolve control friction, retain P007 control investigation. A failure may indicate inappropriate pack timing or angle, not that 2D presentation fails.

### E2 — Same-King animation bake-off (most important production experiment)

**Primary question:** Which original-character workflow gives an expressive result that can be revised and reused affordably?

- Create one small original provisional King model sheet with silhouette, proportions, front/side/rear or three-quarter references, one asymmetric feature and one sword. This is experiment art, not an approved character design. Use same brief and actual display size for three variants: (A) reduced-frame hand drawing, (B) layered 2D cutout/rig, (C) 3D-to-2D bake with simplified original matching mesh or a carefully matched proxy. Avoid treating borrowed stock visual style as original-style quality evidence.
- First test four facings with idle, locomotion and one sword action; then add diagonal views, dodge and hurt only for promising candidates. Hold timing and contact phase constant. Evaluate actual combat and screen-size motion, not just preview GIFs. For each, record first pass source setup separately from later clips.
- **Revision challenge:** move the attack's contact pose earlier by an agreed amount, change sword length/hand placement, and add a visible pouch or cape variation. Time each fix, export and regression. Require rerenderability from editable source, stable foot pivot and repeatable direction labels. Test a second body family or creature only after one workflow passes.
- Metrics: artist hands-on hours and compute time, number of unique drawings/parts/rig operations, direction mistakes, visible weapon swaps, export reruns, manual cleanup per frame, actual texture memory/import time and screen-size silhouette/acting ratings. Use an anonymous A/B/C view if possible; style preference and readability separate.
- Advance if: passes the shared gameplay readability gate, preserves asymmetric design and hero charm, and demonstrates affordable marginal revision/variant effort at the desired quality. Reject or narrow a workflow if repeatable retakes require repainting almost everything, view changes look incoherent, source is inaccessible, or QA cost overwhelms benefit. Consider mixing workflows per asset family if there is no single winner. A longer initial setup is acceptable if later marginal work is demonstrably lower.

### E3 — One creature, two motion styles

**Primary question:** Can a small creature telegraph, attack and retreat believably with very few unique assets?

- Same provisional Glimmer-like design (not canon): use drawn key poses vs cutout/3D-assisted poses, identical movement and tell duration. Use idle/scavenge → notice → protect/anticipate → strike → recoil/recover → retreat. No complex AI, anatomy approval or full species roster.
- Compare enemy response comprehension at eight approach directions and partially occluded positions. Check that a protective tell looks distinct from neutral scavenging and retreat does not appear like death. Add a small separate reflective-object visual if it helps express motive, without changing behavior.
- Advance if first-time players can tell threat vs neutral movement and understand retreat without a tutorial, the creature remains readable near vegetation, and a second similar creature can reuse most motion work. Reject technique if tell is only conveyed through debug UI or if every orientation requires unaffordable redraws.

### E4 — Modular road/waystation and treasure feedback test

**Primary question:** Can a small shared library produce two recognizable spaces, clear navigation and desirable treasure without unique asset overload?

- Choose a single CC0 forest kit + compatible ruin modules. Make two small authored compositions from the same core kit, plus one original focal prop/landmark. Record asset reuse, time to compose second space, material/shader consistency and camera visibility. Use actual terrain collision and camera, avoid random level generation. In a separate condition compare ordinary pickup and special treasure feedback with matched reward values and clear contact events.
- Observe navigation errors, unprompted detours, ability to recognize two spaces, actors/coins lost against background, desired gold and response to treasure sound. Profile frame time and draw calls on the project's actual test device; compare transparent foliage and instancing only if needed. Record screen-size captures.
- Advance if both compositions feel distinct yet consistent, path/actor/treasure remain clear, second composition is meaningfully easier than first, and both players can identify and value the treasure. If the best approach requires a unique mesh for every vista, reduce scope or improve kit design. Do not make full biome production the test.

### E5 — Optional motion assistance / generative challenger

**Primary question:** Does an emerging technique actually reduce total cost of a comparable accepted asset with acceptable provenance?

Only after separate permission to use the relevant service and uploaded material. Compare manual filmed reference + Blender keyframes vs markerless mocap on a single owned recording (e.g., safe mimed dodge or swing), or an image/model generator vs the already tested drawn/kitbash method for one non-signature prototype asset. Same scope, quality, revisions and time logging. Do not upload proprietary character artwork to a service without checking data terms. Save inputs, version, settings, outputs and license. Keep candidate separate from release files. Measure accepted outputs, total iteration, hand cleanup, body/identity drift, licensing/attribution burden and reproducibility. Advance only if the accepted result plus provenance review is materially better than conventional alternative; discard if commercially risky or if an ordinary tool produces equivalent output more reliably. This test does not authorize AI shipping or public use.

### Common experiment log (extend existing Prototype Log; not a second bureaucracy)

```text
Experiment / date / build / tool versions:
Design question and variant:
Asset source and rights ID; experimental-only flag:
Camera / screen size / renderer / gameplay parameters held constant:
Hands-on setup time / learning time / clip time / revision time / QA / compute:
Coverage (actions, directions, missing states), pivots and contact alignment:
Observed player errors and choices / comments (not interpretation):
Art identity and readability judgments / frame time and memory if relevant:
Second-asset or revision cost:
Unresolved technical/licensing issues:
Outcome: Validated / Iterate / Rejected / Inconclusive / Deferred; confidence:
What is supported (and what is not), next smallest test:
```

Use 1–5 descriptive ratings if useful, but don't aggregate into a single art score. A method may be readable but visually generic, or visually striking but technically unsuitable. Required gates before production: rights cleared; rerenderable source; no gameplay regressions; coherent screen-size appearance; direction/contact consistency; reasonable measured revision cost. Numbers like 4/5 readability may be useful comparison goals, not scientifically validated cutoffs. Ask players what happened before asking whether it looked nice.

## 10. GoldKing-specific recommendations and pipeline proposal

### 10.1 Immediate (Strong Recommendation)

1. Use RGS_Dev or SmallScaleInt free knight for a directional combat proxy; choose based on in-engine angle, strike and dodge compatibility. Test one free animal or creature proxy and create a bespoke anticipation pose if missing.
2. Maintain mechanics independent of visual playback. Add a replaceable visual adapter, verified feet/pivot/facing conventions, impact and whiff effects and clean pickup sound. Preserve prototype regressions and use fixed arena tests.
3. Use KayKit free forest and dungeon modules or Kenney + one consistent style family; create a single compact woodland/ruin scene. No large asset import, level generation or major art refactor.
4. Record license provenance now. Treat raw asset redistribution restrictions and collaborator access as actual conditions; no public publishing without clearance.
5. Defer final pixel vs high-res painted style, sprite count, camera settings, exact controls, weapon classes and character look. Better temporary assets help test those decisions.

### 10.2 Minimum viable FIP pipeline (Strong Recommendation; scope not approved)

A practical repeatable chain: **source sketch/mesh → source animation → PNG/GLB export → generated manifest/import → reusable Godot scene → playtest/revision**. Use Blender + Krita (or Pixelorama if relevant) + Godot + Audacity first. Store a small shared color/material swatch set and a one-page art test brief: silhouette and personality, contrast at actual camera, direction labeling, scale, light/shadow, gold material and VFX language. Make one original or provisional King and one original or provisional creature sample rather than attempting the complete cast. An early merchant proxy and visible purchased equipment can test the FIP only if its scope is approved. Exact adventure content remains open.

Suggested conventions, not implementation requirements:

```text
art_source/characters/<asset_id>/         # layered drawings, blend, rig, notes
art_source/environment/<kit_id>/          # source mesh, texture, swatch
art_source/audio/                        # owned or licensed editable source
asset_tools/                             # export script, packer, validation
asset_registry/manifest.csv              # rights + provenance + status
game/assets/generated/<asset_id>/       # PNG/JSON/GLB/wav and Godot resources
game/assets/prototype_vendor/            # isolated temporary external assets
```

Use a separate private asset store or git-lfs only if team/repo and license permit; don't store all downloaded source binaries in the game tree. Paths are suggestions and must fit existing repo conventions. Keep original archives and licenses privately accessible to authorized collaborators. Pin tool versions, save exact source IDs, avoid manual editing of generated sheets, and keep Blender/Krita/Aseprite project masters. Commit a small rebuild script or documented repeatable process. Start with naming by asset/state/direction (e.g., `king_test_attack_ne`) and an explicit direction map; do not enforce a production nomenclature until agreed.

Minimal manifest example (illustrative):

```yaml
id: king_combat_proxy_01
status: prototype_only
source: creator URL
creator: name
license_id: archived license snapshot
acquired_on: YYYY-MM-DD
source_version: package hash or version
ai_provenance: creator-declared no AI | own original | disclosed assistance | unknown
allowed_use: private game tests / release cleared / pending
raw_redistribution: allowed | restricted | unknown
source_files: private source references
export: tool version and settings
frames: action-direction mapping and per-frame durations
pivot: common ground point in frame coordinates
review: rights, art, gameplay, technical status
```

Record contact/event times separately from artwork or derive visual playback against authoritative combat timeline; either way use one agreed source of truth for game timing, not independent contradictory clocks. Animation assets need a stable scale, foot pivot, orientation, sheet bounds, duration and intended semantic state. Weapon sockets and palette masks are useful *if* revision experiment proves them. No need for custom database, universal retargeting system or continuous integration render farm at this stage.

### 10.3 Commercial production workflow candidates

| Candidate | Best use | Adoption condition |
|---|---|---|
| 3D-to-2D offline render with stylized materials and hand-drawn corrections | Directional hero, equipment families, compatible humanoid enemies | Original visual style match + convincing sword/dodge, efficient revision/reuse, acceptable texture footprint |
| Multi-view 2D skeletal/cutout with replacement poses | NPCs, compact creatures, dialogue and idle personalities, modular clothes | View transitions and pose expression work; rig compatibility and export tested; runtime only if needed |
| Reduced-frame original hand-drawn | Signature hero motion, distinctive monsters, mythic gestures, effects, portraits | Measured scope manageable; directional views and weapon variation cost understood |
| Modular 3D kit + hand-authored hero landmarks + procedural variants | Forest/road/ruins/camp and future related regions | Same kit supports distinct compositions, consistent style, clear combat, acceptable performance |
| Targeted freelance specialist | Rig setup, key animation, creature posing or visual style review that blocks the team | Defined deliverable + rights/source handoff; quote based on sample and revision needs, not generic hourly assumption |

Use the best tool per asset type instead of one pipeline for every creature and prop. Reserve original artistic labor for distinctive silhouette, emotional acting, important treasure, memorable folklore and landmarks. Low-value repeated foliage, generic movement and routine file handling are where reuse/automation is most valuable. For outsourced work, require layered/editable source, specific rights for commercial game and marketing, explicit modification rights, agreed provenance policy and handoff/acceptance criteria; costs depend on complexity and contract, not estimated here.

### 10.4 Deferred and expanded/dream directions

- **Deferred:** full wardrobe combinations, 16-direction hero library, every weapon class, complex runtime skeletal renderer, large procedural asset tool suite, broad asset-generation subscriptions, crowds and full multi-biome library. Each may become valuable when a measured need arises.
- **Expanded candidate:** masks for equipment/gold variations, dedicated pose libraries per body family, render batches for style changes, procedural trim sheets and authored material/foliage presets, selected advanced VFX tooling. Only after FIP feedback.
- **Dream version:** bespoke cinematic acting, high-end animated portraits, richly varied regional architecture, unique mythological animations and expressive gold transformations. Do not include them merely because the pipeline might technically support them. Gold powers are unresolved and no visual treatment should establish them as canon.

### 10.5 Production acceptance checklist

Before any asset becomes production-approved, verify: documented rights and creator/AI provenance; editable source available; style family and scale; all required view/state coverage; consistent pivot and weapon hand; real timing and readable telegraph; on-screen contrast; performance and occlusion; clean export and replacement; no regressions; human review by the team. Use this as a compact review checklist, not mandatory paperwork for every disposable test pose. Mark prototype-only art in the asset register and remove or replace it before release if not approved.

## 11. Risks and unresolved questions

| Risk / unresolved question | Consequence | Next step / proposed mitigation |
|---|---|---|
| Final character style and proportions unknown | Choosing a rig or sprite resolution too early can create rework. | Compare two style treatments at actual screen size, not just illustrations; experiment with provisional model sheet. |
| Independent aim and facing unresolved | Asset may not provide strafing/backwards locomotion or visually truthful diagonal attack. | Test state coverage independently; avoid designing controls around an available sheet. |
| Camera and renderer provisional | Billboard/lighting/depth changes may invalidate baked angle or shadows. | Preserve existing camera for tests; document capture assumptions; compare one pitch/zoom variation. |
| Weapon/equipment roster unresolved | Unlimited unique animation variants multiply production cost. | Establish shared animation families only after combat distinctions are known; compare swap and new motion cost. |
| 3D rig setup and skill ramp | Initial investment can overwhelm a small team. | Start with licensed stock rig for feasibility then matched original silhouette; consider targeted contractor only if bottleneck. |
| Cutout pose stiffness or directional artifacts | Cheap animation may fail to communicate powerful hits and creature behavior. | Replace extreme pose art and add handcrafted accents; use another method for signature actions. |
| Baked texture growth | High-res facings and equipment variants increase memory, import time and storage. | Measure on target renderer; trim/pack, reuse layers, limit variants; avoid unsupported platform assumptions. |
| Incompatible environmental style | Stock kit becomes generic-looking, undermining folklore identity. | Original landmarks, palette unification, custom motifs, designed composition and curated asset library. |
| Third-party asset and runtime licensing | Misuse through shared repo, redistribution, seat, source or export constraints. | Archive exact license, verify collaborator rights and versions, use private restricted storage and release review. |
| AI training and provenance uncertainty | Potential infringement, copyrightability/disclosure and audience trust risks. | Conventional-first recommendation, separate experiments, documented sources and policy review before release. |
| Tool churn / vendor dependency | Plugin or subscription breaks rebuilds, export or engine upgrade. | Prefer portable exports, pin versions, test exports with actual project version, maintain offline source. |
| Polishing before learning | Good-looking test may mask bad controls; large art budget spent on discarded design. | Preserve A/B baseline; cap experiments; only advance after readable, enjoyable play evidence. |
| Small-sample research | Developer preference does not prove broad player appeal. | Fresh-player tests where possible; record observed behavior and alternative explanations. |

Open questions for the Asset Development & Art Pipeline workshop:

- Which character visual language fits the King: painterly, graphic/cel-shaded, pixel art, illustrated cutout or another hybrid? What shapes communicate charisma and proud but lovable greed?
- At gameplay scale, how many directions and distinct locomotion states are necessary for honest attack/aim presentation? When do direction changes occur during attacks?
- What level of camera flexibility must survive (cinematic pitch/zoom, conversations), and do hero sprites need separate presentation for those cases?
- Which actual weapons can share a rig/motion family? Which absolutely need distinctive motions? How is visible carried wealth represented without introducing an unapproved movement penalty?
- Are Glimmers better served by a rig family or a handful of hand-drawn poses? Their anatomy and exact combat behavior remain open.
- What platform/device and memory/frame-time targets will eventually govern production? Current prototype renderer is not a permanent production decision.
- How many character, creature and environment asset families does the approved FIP actually require? No FIP content scope is authorized by this report.
- What commercial AI policy and audience communication standard does the team adopt after reviewing the separate sentiment research?
- What time/cash budget can the team actually commit, and who will own art pipeline maintenance, asset review and licenses?

**Research limitations:** No installed Godot integration or asset trial was performed. Some ZIP layouts, file contents, actual per-clip rights or tier coverage, dynamic subscription prices, exporter compatibility and training dataset disclosures remain unresolved. Report estimates are intentionally broad. The practical experiments are recommendations rather than findings. The current web listings can change; no money has been spent. No project file has been modified except creation of this separate research report. A Markdown deliverable was chosen for repository and project-source compatibility; the format was not specified by the requester.

## 12. Sources and references

**GoldKing authority (available project files, reviewed 2026-11-28):** `GOLDKING_CONTEXT.md` (last reviewed Nov 23); `GOLDKING_DECISION_LOG.md` (Nov 27 consolidation); `GOLDKING_GAMEPLAY_FOUNDATION.md` (Nov 27 §9); `GOLDKING_PROTOTYPE_LOG.md` (P001–P007); `GoldKing_Phase3_Research_Application_Working_Reference.md` (v0.1, Nov 18 with Nov 27 annotation); `GOLDKING_EARLY_ADVENTURES_WORKING_v0.2.md` (Nov 27). The Decision Log governs approval status, not this report.

**External sources:** direct links below and in the report; accessed for this research on 2026-11-28. Source IDs in the report identify evidence, not independent corroboration of every recommendation. Creator listings establish advertised availability and rights, not independent file or rights audit. Check original archives and terms before use.

### Asset creator listings / licenses

- A1 — [RGS_Dev animated 2D top-down character](https://rgsdev.itch.io/free-animated-2d-top-down-8-directions-character-warrior-by-rgsdev).
- A2 — [SmallScaleInt eight-direction character pack](https://smallscaleint.itch.io/8-directional-top-down-character-pack).
- A3 — [Seruwin 8-direction base](https://seruwin.itch.io/sprite-base-v1).
- A4 — [MediArt 8-direction pixel base](https://mediart.itch.io/8-direction-pixel-character-base).
- A5 — [Antahonist free adventurer](https://antahonist.itch.io/top-down-adventurer).
- A6 — [Gamekrazzy 8-direction character](https://gamekrazzy.itch.io/8-direction-top-down-character).
- A7 — [Elthen porcupine sprites](https://elthen.itch.io/2d-pixel-art-porcupine-sprites), linked creator license and clarifications on page.
- A8 — [Quaternius animated animals](https://quaternius.com/packs/ultimateanimatedanimals.html), [low-poly animated animals](https://quaternius.itch.io/lowpoly-animated-animals).
- A9 — [Quaternius animated monster](https://quaternius.com/packs/animatedmonster.html).
- A10 — [KayKit Forest](https://kaylousberg.itch.io/kaykit-forest).
- A11 — [KayKit Dungeon](https://kaylousberg.itch.io/kaykit-dungeon-pack).
- A12 — [Kenney Fantasy Town](https://kenney.nl/assets/fantasy-town-kit).
- A13 — [Quaternius Ultimate Stylized Nature](https://quaternius.com/packs/ultimatestylizednature.html).
- A14 — [KayKit Adventurers](https://kaylousberg.itch.io/kaykit-adventurers).
- A15 — [Quaternius Universal Animation Library](https://quaternius.com/packs/universalanimationlibrary.html).
- A16 — [Poly Haven license](https://polyhaven.com/license).
- A17 — Kenney [Impact](https://kenney.nl/assets/impact-sounds), [RPG](https://kenney.nl/assets/rpg-audio), [Interface](https://kenney.nl/assets/interface-sounds) sounds.
- A18 — Sonniss [GDC bundle](https://gdc.sonniss.com/), [license](https://sonniss.com/gdc-bundle-license/), [archive](https://sonniss.com/gameaudiogdc/).
- A19 — [Kenney Particle Pack](https://kenney.nl/assets/particle-pack).
- A20 — [Skulitom Sword Slash](https://skulitom.itch.io/sword-slash-pixel-fx).
- A21 — [Tiny Pixel FX Pack](https://yema7582.itch.io/tiny-pixel-fx-vol1).

### Tool manuals, price and runtime references

- T1 — Godot [AnimatedSprite3D](https://docs.godotengine.org/en/stable/classes/class_animatedsprite3d.html), [SpriteFrames](https://docs.godotengine.org/en/stable/classes/class_spriteframes.html).
- T2 — Godot [SpriteBase3D](https://docs.godotengine.org/en/stable/classes/class_spritebase3d.html).
- T3 — Godot [3D formats](https://docs.godotengine.org/en/latest/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html), [3D skeleton retargeting](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/retargeting_3d_skeletons.html). Match documentation to actual installed version; latest documentation may describe unstable features.
- T4 — Blender [license](https://www.blender.org/about/license/), [CLI rendering](https://docs.blender.org/manual/en/latest/advanced/command_line/render.html).
- T5 — Krita [license](https://krita.org/en/about/license/), [animation rendering](https://docs.krita.org/en/reference_manual/render_animation.html).
- T6 — Aseprite [FAQ and price](https://www.aseprite.com/faq/), [CLI](https://aseprite.org/docs/cli/).
- T7 — Godot [2D skeletons (4.4)](https://docs.godotengine.org/en/4.4/tutorials/animation/2d_skeletons.html).
- T8 — Godot [SubViewport](https://docs.godotengine.org/en/stable/classes/class_subviewport.html), [ViewportTexture tutorial](https://docs.godotengine.org/en/stable/tutorials/shaders/using_viewport_as_texture.html), [viewports](https://docs.godotengine.org/en/stable/tutorials/rendering/viewports.html).
- T9 — Esoteric Software [Spine purchase](https://esotericsoftware.com/spine-purchase), [license](https://esotericsoftware.com/spine-editor-license), [Godot runtime](https://us.esotericsoftware.com/spine-godot).
- T10 — Blender [Geometry Nodes introduction](https://docs.blender.org/manual/en/latest/modeling/geometry_nodes/introduction.html).
- T11 — Godot [MultiMesh](https://docs.godotengine.org/en/stable/classes/class_multimesh.html), [3D optimization](https://docs.godotengine.org/en/stable/tutorials/performance/optimizing_3d_performance.html), [GPUParticles3D](https://docs.godotengine.org/en/stable/classes/class_gpuparticles3d.html).
- T12 — Pixelorama [home](https://pixelorama.org/), [license](https://github.com/Orama-Interactive/Pixelorama/blob/master/LICENSE), [releases](https://github.com/Orama-Interactive/Pixelorama/releases).
- T13 — [LibreSprite source and releases](https://github.com/LibreSprite/LibreSprite/releases).
- T14 — [DragonBones organization](https://github.com/DragonBones).
- T15 — [Synfig repository](https://github.com/synfig/synfig/).
- T16 — Rive [pricing](https://rive.app/pricing), [runtime overview](https://github.com/rive-app/help-center/blob/master/runtimes/overview.md).
- T17 — Adobe [Mixamo FAQ](https://helpx.adobe.com/creative-cloud/faq/mixamo-faq.html), [license FAQ clarification](https://community.adobe.com/questions-696/mixamo-faq-licensing-royalties-ownership-eula-and-tos-589400?lang=en).
- T18 — Cascadeur [pricing](https://cascadeur.com/plans), [FAQ](https://cascadeur.com/help/faq).
- T19 — [SpriteBatchRender](https://github.com/pekkavaa/SpriteBatchRender), [blender-spritesheet](https://github.com/bgivenb/blender-spritesheet).
- T20 — [EightWay Sprite Renderer devlog](https://pixelturn.itch.io/eightway-sprite-renderer/devlog/1676959/eightway-sprite-renderer-10-is-out-blender-characters-to-8-direction-sprites-godot-spriteframes).
- T21 — [Audacity FAQ](https://www.audacityteam.org/faq/).
- T22 — [Effekseer Godot 4 plugin](https://github.com/effekseer/EffekseerForGodot4), [release history](https://github.com/effekseer/EffekseerForGodot4/releases).

### Developer accounts

- C1 — Thomas Vasseur, Motion Twin, 2018, [Art Design Deep Dive: Using a 3D pipeline for 2D animation in Dead Cells](https://www.gamedeveloper.com/production/art-design-deep-dive-using-a-3d-pipeline-for-2d-animation-in-i-dead-cells-i-); [weapon animation interview](https://www.gamedeveloper.com/design/designing-each-of-the-50-weapons-in-i-dead-cells-i-to-feel-distinctive).
- C2 — Supergiant Games, [Inside Hades – 3D Modeling & Rigging](https://www.youtube.com/watch?v=cYJ6d1ifSqA); [art team interview](https://mcvuk.com/business-news/behind-the-art-of-hades-we-value-artistic-integrity-and-excellence-in-artistic-craft-at-supergiant-however-were-first-and-foremost-a-game-design-lead-team/); [developer forum explanation](https://steamcommunity.com/app/1145360/discussions/0/1738883810796606862/).
- C3 — Dead Mage, [Children of Morta postmortem](https://www.gamedeveloper.com/design/postmortem-children-of-morta).
- C4 — ACMI, [Julian Wilton interview](https://www.acmi.net.au/stories-and-ideas/making-games-julian-wilton-massive-monster/); Esoteric Software [Spine showcase developer testimony](https://en.esotericsoftware.com/spine-showcase).
- C5 — [2D Animation at Klei Entertainment, GDC Vault](https://gdcvault.com/play/1020949/2D-Animation-at-Klei); Klei [mod asset tools](https://kleiforums.com/forums/topic/27247-new-asset-tools-animations-textures-sounds-and-layouts/); [developer explanation of symbol-based pipeline](https://gamedev.stackexchange.com/questions/44319/what-animation-technique-is-used-in-dont-starve?noredirect=1).
- C6 — [Andrew Shouldice interview](https://www.thexboxhub.com/the-tunic-interview-an-exclusive-chat-with-polymath-designer-andrew-shouldice/); [Tunic team interview](https://www.gamedeveloper.com/design/designing-content-for-no-one-an-interview-with-the-team-behind-tunic).
- C7 — DigiPen, [Hades II graphics programmer interview](https://www.digipen.edu/showcase/news/hades-2-graphic-programmer).

### AI tool and policy sources

- AI1 — Adobe [Firefly FAQ](https://helpx.adobe.com/firefly/web/get-started/learn-the-basics/adobe-firefly-faq.html).
- AI2 — PixelLab [home](https://www.pixellab.ai/), [terms](https://www.pixellab.ai/termsofservice), [FAQ](https://www.pixellab.ai/docs/faq).
- AI3 — Meshy [pricing](https://www.meshy.ai/pricing), [terms](https://www.meshy.ai/terms-of-use), [ownership](https://help.meshy.ai/en/articles/10137554-what-is-the-ownership-of-the-generated-models).
- AI4 — Rokoko [Vision](https://www.rokoko.com/products/vision), [pricing](https://www.rokoko.com/pricing).
- AI5 — DeepMotion [Animate 3D plans](https://www.deepmotion.com/pricing-animate3d), [FAQ](https://deepmotion.com/faq).
- AI6 — Valve [Steamworks Content Survey](https://partner.steamgames.com/doc/gettingstarted/contentsurvey).
- AI7 — United States Copyright Office [AI report Part 2 summary, 2025](https://www.copyright.gov/newsnet/2025/1060.html).

---

**Research handoff:** Review in GoldKing Asset Development & Art Pipeline. Decide whether to approve a tightly scoped expressive asset test and a same-character comparison. Do not update the Decision Log as though this research were approved. Record any subsequent approvals separately and use playable evidence to choose the pipeline.
