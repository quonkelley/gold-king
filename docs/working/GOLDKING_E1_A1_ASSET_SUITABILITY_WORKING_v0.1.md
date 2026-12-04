# GoldKing — E1-A1 Asset Suitability Investigation

**Version:** 0.1 (2026-12-03; archive inspection added the same day; E1-A2 §§28–29 added 2026-12-03; inspection and closeout §§30–31 added 2026-12-04)
**Status:** Closed working reference: the single E1 record (A1 asset suitability, A2 implementation, acceptance). Authorized by *Presentation-First Combat Evaluation* (Decision Log, 2026-12-03); E1 accepted by *Minimum Evaluable Presentation Acceptance & Working Baseline* (2026-12-04; E1-A3 omitted). Sections 1–27 are the A1 record as written; their statements about repository contents and integration predate E1-A2. Not an asset finalization, pipeline, specification or prototype finding.
**Branch:** `investigation/e1-a1-asset-suitability` (from `main` @ `9db2050`)

## 1. Evidence levels used here

| Label | Meaning |
|---|---|
| **[Listing]** | Read from the creator's itch.io page on 2026-12-03. Advertised, not verified. |
| **[Archive]** | Verified by inspecting the downloaded archive (file listing, license text, sheet pixels, `atlas.json`), outside the repository. |
| **[Viewed]** | The agent looked at the spritesheet images. This is an image inspection, not an in-engine observation. |
| **[Code]** | Verified by reading the repository at `9db2050`. |
| **[Test]** | Automated headless Godot 4.7.2 run (Windows). |
| **[Estimate]** | Planning estimate or recommendation; unverified. |

**No asset was imported into Godot and no in-engine rendering was observed.** The archives were inspected outside the repository. Nothing was copied into the repository.

## 2. P007 presentation baseline [Code]

| Area | Current implementation |
|---|---|
| Player visual | `game/player/player.tscn` → `Visual` (`Sprite3D`, `billboard = 2` fixed-Y, `alpha_cut = 1`, `pixel_size = 0.0042`, centred at y = 0.8). Texture `placeholder_king.svg` (64×96, imported at `svg/scale = 4` → ≈1.61 m tall). Left/right `flip_h` only. |
| Enemy visual | `game/prototypes/p007/training_enemy.tscn` → `Visual` (`Sprite3D`, same billboard and alpha-cut, `pixel_size = 0.0045`; 64×88 SVG at scale 4 → ≈1.58 m). `flip_h` only. `HealthLabel` `Label3D`. |
| Collision | Both: `CapsuleShape3D` r 0.45 m, h 1.5 m, centred at y 0.75. |
| Facing | `combat_king.gd`: `facing_index` 0–7 (0 = right/+X, 2 = down/+Z, 6 = up/−Z). Eight-way snap of movement input (deadzone 0.35), or of the bearing to the enemy while focused (Mode B). |
| Movement | P001 `player.gd`: 5 m/s, acceleration 80, deceleration 120, camera-relative (no camera yaw). Facing and travel are already independent while focused. |
| Attack | `attack_phase` IDLE → WINDUP 0.08 s → ACTIVE 0.12 s → RECOVERY 0.20 s (0.40 s total). `attack_dir` is snapshotted at the start. 110°, 1.4 m sector from the ground point. |
| Dodge | 1.75 m over 0.20 s; invulnerable 0.04–0.16 s; cooldown 0.70 s; can cancel only the last 0.10 s of recovery. Visual feedback is a tint only. |
| Enemy | `training_enemy.gd`: IDLE / APPROACH (3 m/s) / WINDUP 0.50 s (direction commits at 0.25 s) / STRIKE 0.15 s / RECOVERY 0.60 s / DEFEATED. 90°, 1.8 m strike sector. No stagger, no retreat. |
| Hit detection | `combat_sector.gd`: point-in-sector on the XZ plane, tested against the opponent's **ground point** only. |
| Existing cues | Floor sector meshes: King `FacingCue`, `SwordArc` (faint in windup, bright when active), `FootMarker`; enemy `Telegraph` (faint aiming, solid committed, bright strike), `FootMarker`. Tints for hurt, dodge, invulnerability, enemy recovery and defeat. `Label3D` popups, hit sound, focus marker and ring, HUD, F3 debug, F4 hold enemy, F2 mode switch. |
| Camera | `p001_follow_camera.gd`: perspective, FOV 45°, pitch 52°, distance 11 m, no yaw. |
| Input | `move_*`, `attack` (J / Space / pad X), `dodge` (Shift / pad B), `target_focus` (Tab / RB), `restart_test` (R / Back). |
| Tests | `tests/p007_regression.gd` (266 checks); `tests/p007_combat_diagnostic.gd` (report-only). |

**Smallest visual integration boundary [Estimate]:** gameplay already exposes, read-only, everything a visual needs:
- King: `facing_index`, `attack_phase`, `attack_elapsed`, `dodging`, `is_invulnerable()`, `damaged` / `defeated`, and velocity.
- Enemy: `state`, `state_time`, `committed`, `strike_dir`, `hit_taken` / `defeated`.

A disposable, separate scene can instance the P007 scene and hide each `Visual`. A child `AnimatedSprite3D` per character, driven by one small script that only reads this state, would replace it. No gameplay script, timing, geometry or collision changes, and no generalized animation architecture is needed.

## 3. Acquisition and provenance

Quon downloaded both archives manually on 2026-12-03 through each creator's free "No thanks, just take me to the downloads" path: no payment, no account and no added terms. They were found in Quon's Downloads folder; the stated `workspace/Asset_Pipeline_MEP_Assets` folder was empty when checked. They were inspected read-only and extracted into a temporary scratch folder outside the repository.

| | SmallScaleInt — HD Knight (free edition) | Cole Foster — Monster Anim Pack |
|---|---|---|
| Source | https://smallscaleint.itch.io/hd-8-directional-top-down-character-pack-1 | https://colefoster.itch.io/monster-anim-pack |
| File | `2D HD Character Knight.zip`, 14,449,039 bytes | `monster-anim-pack-v1.zip` (listed as v1.1.0), 4,147,945 bytes |
| SHA-256 | `5fbcdae05c1c55cf4677f65e7fc29e272a82b64b6f46ca86e0715c9e5bc59882` | `30345909bec8cbdfefecad922b241f1ee434dfa5033e01437f1a99abbd0d0e26` |
| Contents [Archive] | 29 PNG sheets in `Spritesheets/With shadows/`, dated 2024-10-19 (two shield clips 2025-02-23). **No license file, no readme, no shadowless sheets.** | `LICENSE.txt`, `README.txt`, 25 sheets, per-frame PNGs, 25 `.aseprite`, `atlas.json`, GIF previews, projectiles, `examples/godot/` (GDScript + `run_demo.sh` + `compare.py`; **not executed**). Files dated 2026-10-29. |
| License | Listing only: "Standard Commercial License". Commercial use and modification allowed; **"Cannot resell, redistribute, or sublicense the raw asset files themselves."** Nothing in the archive confirms or changes this. | **CC0 1.0 confirmed in archive** (`LICENSE.txt`, full legal code included): copy, modify, distribute, commercial use, no credit required. The waiver covers "the artwork, generator code and metadata". |
| Collaborator / repo | **Unclear: keep it out of version control.** A creator comment on the listing ("no per seat limit if used within the same project") is not license text. The free Knight costs nothing, so each collaborator can download their own copy. | **Permitted.** CC0 allows committing selected sheets to the repository, if the team chooses to. |
| AI / provenance | "No generative AI" listing tag (creator declaration). Creator says the sprites are rendered from 3D and then touched up. | "No generative AI" tag; README and listing say art is generated by original Python drawing code. The listing was published around 30 Nov 2026 (very new; declaration only). README says it was made to match the creator's "Voxel Dungeon Pack" (not used here). |
| Attribution | Not required. | Not required (appreciated). |

Alternatives not pursued: RGS_Dev Animated 2D Top Down Character (free, with the same no-redistribution clause); RGS_Dev Spike (paid, minimum $1.30, outside the $0 budget); SmallScaleInt standard 64×64 Knight (free, same license).

## 4. Animation coverage — verified against archives

### Player — SmallScaleInt HD Knight

**Layout [Archive]:** every sheet is 1920×1024 RGBA with a transparent background. It is a grid of 15 columns × 8 rows of 128×128 cells: one row per direction, **15 frames in every row of every clip** (no empty cells found). No frame-timing data is supplied. In cell (0,0) the figure, including its baked shadow, spans roughly x 45–92, y 47–106: about **58 px tall, with the feet near y ≈ 105**. The camera angle is a steep, high top-down three-quarter view [Viewed]. **Which direction each row represents is not documented and must be confirmed in engine.**

| P007 need | Actual clip | Directions / frames | Can it represent P007 honestly? | Limitation / minimal workaround |
|---|---|---|---|---|
| Idle | `Idle.png`, `Idle2.png` | 8 × 15 | Yes | — |
| Forward locomotion | `Walk.png`, `Run.png` | 8 × 15 each | Yes | Run better matches 5 m/s; pick in engine. |
| Backward locomotion | `RunBackwards.png` | 8 × 15 | Likely | No walk-backwards clip; the run speed is an acceptable match. |
| Strafing | `StrafeLeft.png`, `StrafeRight.png` | 8 × 15 each | Likely | Choose by the angle between velocity and `facing_index` (focused mode). |
| Eight directions | All clips | 8 rows | Yes, 1:1 with `facing_index` | Row-to-direction order unverified. |
| Basic melee attack *(frame ranges in this row are superseded by §9.2)* | `Melee.png`, `Melee2.png` (also `MeleeRun`, `MeleeSpin`) | 8 × 15 each | **Not honestly as delivered** | **Both melee clips bake a large white slash-trail effect into roughly frames 6–15** [Viewed]. Its shape and extent do not match P007's 110°/1.4 m sector, and in several rows it covers much of the cell. That would misrepresent the real hit area, which is a stated stop condition. The minimal workaround is frame selection, not artwork editing: use only the pre-trail frames (≈1–6) for windup and active, show recovery with a return-to-idle frame, and keep P007's native floor arc as the truth cue. Whether the pre-trail frames read as a swing must be judged in engine. |
| Anticipation | `Melee` / `Melee2`, frames ≈1–4 | — | Pose exists | P007 windup is 0.08 s, so only 1–2 frames will be visible. That is honest to P007, but anticipation will be brief. |
| Contact pose | `Melee` frames ≈5–7 | — | Uncertain | Contact frames overlap the start of the baked trail in some rows. |
| Recovery | `Melee` frames ≈8–15 | — | **No (trail)** | Use idle, or the early frames reversed, for the 0.20 s recovery. |
| Dodge / roll | `Rolling.png` | 8 × 15 | Yes: distinct full forward roll [Viewed] | Compress 15 frames into P007's 0.20 s (≈13 ms per frame, so many frames are skipped at 60 fps). Keep the invulnerability tint. |
| Hurt | `TakeDamage.png` | 8 × 15 | Yes | Play as an overlay; must not imply stun (P007 has none). |
| Defeat | `Die.png` | 8 × 15 | Yes | — |
| Directional consistency | — | — | Unverified | Inspect in engine. |
| Shadow | Baked into every frame | — | **Risk** | A large dark shadow is cast toward lower-left in the sheets [Viewed]. It may clash with the scene's `DirectionalLight3D` and visually displaces the ground point. Free edition has no shadowless alternative (paid only). Disable the sprite's own cast shadow; judge readability in engine. |

### Enemy — Cole Foster stag beetle (`stag_beetle_verdigris`; emerald and amethyst palettes identical in layout)

**Layout [Archive]:** 64×64 cells, 2× art pixel. Rows go by direction × animation: down, left, right, up, each with idle, walk, attack, hurt and death. Left is drawn separately, not mirrored. `atlas.json` gives a per-frame `durationsMs` and a fixed feet anchor of **(32, 60)** for every frame. Nearest filtering is required.

| P007 need | Actual clip | Directions / frames (ms) | Honest? | Limitation / minimal workaround |
|---|---|---|---|---|
| Idle | `*_idle` | 4 dirs × 4 (260/170/240/180, loops) | Yes | — |
| Approach | `*_walk` | 4 × 6 (110/90/120/110/90/120, loops) | Yes | — |
| Directional views | — | **4 cardinal** | **Diagonal limitation** | Snap `strike_dir` to the nearest cardinal direction, so a diagonal attack shows a view up to 45° off. The floor `Telegraph` stays authoritative and visible. Readability on diagonal approaches needs human review. |
| Warning (0.50 s windup) | `*_attack`, frames 0–1 | `anticipationFrame: 1` (110, 240 ms) | Yes by mapping | Hold frame 0 while aiming (0–0.25 s) and frame 1 once committed (0.25–0.50 s). **At 64 px the anticipation pose differs only slightly from walking** [Viewed]. Readability is uncertain, so keep the telegraph. |
| Active strike (0.15 s) | `*_attack`, frames 2–3 | `strikeFrame: 2`, `impactHoldFrame: 3` (70, 170 ms) | Yes | — |
| Recovery (0.60 s) | `*_attack`, frames 4–5, then hold | 110, 130 ms | Partial | Play frames 4–5, then hold the last frame or idle while keeping P007's existing recovery tint. Risk: recovery reads as idle. |
| Hurt | `*_hurt` | 4 × 3 (80/120/150; frame 0 white flash) | Yes | Overlay only; P007 has no stagger. |
| Defeat | `*_death` | 4 × 7 (last frame 1000 ms, hold) | Yes | — |
| Retreat | — | — | Not required | P007 has no retreat. |
| Scale vs collision | — | — | Note | The beetle is a low, wide quadruped while P007's enemy capsule is 1.5 m tall. Hits use ground points only, so the footprint matters more than height. Visible size versus the 0.45 m radius needs in-engine judgment. |

## 5. Compatibility analysis

| Item | Status | Notes |
|---|---|---|
| Import / `SpriteFrames` | Not run in this project | Both packs are plain PNG grids that Godot's built-in `AnimatedSprite3D` / `SpriteFrames` can use, with no addon. The Cole Foster README says its own example builds `SpriteFrames` from `atlas.json` and was tested on Godot 4.7.2 (creator claim; not run here). |
| Scale [Estimate] | Arithmetic only | Knight: ≈58 px figure → `pixel_size` ≈ 0.028 for ≈1.6 m. Beetle: 64 px cell at about 1.2–1.5 m wide gives `pixel_size` ≈ 0.02. Verify in engine. |
| Pivot / ground contact | Data available | Beetle anchor (32, 60) is documented. Knight feet are near y ≈ 105 of 128 (measured on one cell), so offset `Sprite3D` accordingly and confirm per direction. |
| Camera angle | Not observed | Knight renders from a steep top-down angle, roughly compatible with the 52° pitch. A fixed-Y billboard will foreshorten it; compare fixed-Y against full billboard visually. |
| Facing under focus | [Code] | `facing_index` is independent of velocity in Mode B, so backward and strafe selection needs no gameplay change. |
| Sprite vs hit geometry | Known P007 issue + new risk | Ground-point hits stay as in P007. The Knight's baked slash trail would directly contradict the real sector unless it is excluded (§4). |
| Gameplay authority | Design constraint | Visuals read state each frame and never write it. Clip completion never drives gameplay. |

## 6. Recommendation and proposed E1-A2 scope [Estimate]

**Recommendation:**
- **Enemy:** proceed with the Cole Foster stag beetle. CC0 is confirmed in the archive, the timing and anchor data are clean, and anticipation, strike and impact frames map directly onto P007's enemy phases. Its known limits are 4-direction diagonals and a subtle anticipation pose at 64 px.
- **Player:** proceed **only conditionally** with the SmallScaleInt HD Knight. Locomotion, backward, strafe, roll, hurt and death coverage is strong in 8 directions. However, both melee clips bake a slash trail that misrepresents P007's attack area, and the free sheets carry a large baked shadow.

Before committing E1-A2 effort, Quon should look at `Melee.png` / `Melee2.png` and decide whether the "pre-trail frames only + native floor arc" workaround is acceptable. If it is not, the next candidate is the free RGS_Dev Animated 2D Top Down Character, which is not yet inspected. Do not edit the Knight artwork to remove the trail; that is the "extensive artwork modification" stop condition.

**Proposed E1-A2 (requires approval):**
- One disposable scene (e.g. `game/prototypes/e1/`) that instances the unchanged P007 scene and swaps only the two `Visual` nodes for state-reading `AnimatedSprite3D` adapters (two small scripts).
- A key to toggle placeholder vs stock art under identical mechanics, with the existing floor cues kept.
- Knight sheets in a git-ignored local folder with a manifest (URL, file name, SHA-256). Beetle sheets may be committed (CC0).
- Existing P007 tests unchanged, plus one check that the adapters never alter gameplay state.
- Effort: ≈4–8 dev hours, excluding human evaluation. Kenney CC0 audio would be a separate, optional step.

## 7. Manual inspection still required

1. Look at the Knight's `Melee.png` / `Melee2.png`, frames 1–6 and 6–15, and decide whether the trail-excluded swing is an acceptable proxy.
2. After any E1-A2 approval, in engine:
   - Knight scale next to the 1.5 m capsule; feet on the `FootMarker`.
   - All 8 Knight directions read correctly at the 52° camera.
   - Backward and strafe work while focused; the swing pose agrees with the floor arc.
   - The roll is distinct from walking.
   - Baked shadow versus scene shadow.
   - The beetle's warning is readable on cardinal **and** diagonal approaches; its recovery is distinguishable from idle.
   - Visible beetle size versus actual hit range.

## 8. Validation performed [Test]

Godot `4.7.2.stable.official.ed1daf0bf` (Windows, `--headless`), branch at `9db2050` plus documentation edits only:
- P003 114/114, P004 71/71, P005 84/84 and P007 266/266 passed.
- **P006 was intermittent:** "Space swings the sword and opens the chest; nothing else happens" failed in 2 of 3 runs (160/161) and passed in 1. No code changed on this branch, so this is a pre-existing input-timing flake. It was not investigated (out of scope).

No tests were affected by the archive inspection, which made no repository changes other than this note.

---

# Follow-up pass (2026-12-03): player alternatives, Knight clean frames, first render evidence

Sections 1–8 above are preserved as originally recorded; this pass adds to them and corrects one point. Evidence labels are the same, plus **[Rendered]**: a screenshot captured from Godot 4.7.2 (Windows, Forward Mobile, D3D12) through the **unchanged** P007 camera, arena and lighting, and viewed by the agent. Rendered evidence is not human playtest evidence: **no human has viewed these renders in motion, and no playtest has been run.**

## 9. Knight melee re-inspection

### 9.1 Method [Archive + Viewed]

- **Opaque-area measure.** For each 128×128 cell, count the light, low-saturation opaque pixels and compare against `Idle` (≈40–80 per cell). The slash trail is light grey-white.
- **Contact sheets.** Labelled sheets (frame number × row on a mid-grey background) were built for `Melee`, `Melee2`, `Rolling`, `RunBackwards` and `StrafeLeft`. Because they are derived from restricted art, they are kept **outside the repository** in the session scratch folder (`…\scratchpad\previews\knight_*_contact.png`).

An earlier pure-white threshold measure undercounted the grey parts of the trail. It is superseded by the light-area measure below.

### 9.2 Exact trail and clean frames (1-based frame numbers)

Light area per frame, `Melee` (row: f1…f15):

```
r0  61  58  64  69  75 112 253 363 418 476 421 332 282 193 123
r1  81  79  64  77  74  90 248 408 490 527 456 363 289 209 128
r2  47  95  87  85  95 117 244 395 502 530 468 354 284 168 114
r3  50 113 135 128 120 124 225 328 422 432 371 306 257 161 104
r4  64 140 165 170 161 161 206 267 341 362 329 271 235 161 108
r5  85 127 154 162 147 164 251 270 319 320 292 266 235 148 112
r6  78  87 103 106 111 140 232 274 349 346 311 253 215 144 120
r7  68  75  74  60  81 135 215 301 370 387 316 283 246 183 123
```

Light area per frame, `Melee2`:

```
r0  69  97 114 122 105 115 106 117  75  67  86 107 126  87  79
r1  75  84  89 116 110 120 103 118  88  74  87 125 107  84  76
r2  39  54  61  99  91 111  93 137 162 134 146  76  57  44  45
r3  41  52  46  55  75 141 152 203 270 210 175  86  91  71  53
r4  63  74  69  80  59 157 172 238 325 229 151 129 129  93  90
r5  77 108 100 100  56 140 178 233 288 225 124 159 141 114 106
r6  76 122 110 112  78  99 112 209 250 175 138 150 115 102  96
r7  74 110 120 104  85  91  90 142 153 104 118 112 119  90  95
```

Rows r3–r5 have a larger raised-shield/armour area, so their idle-like baseline is higher. Values were read together with the contact sheets.

| Clip | Clean frames, all 8 rows | Trail frames | Contact pose | Recovery |
|---|---|---|---|---|
| `Melee` (wide sweeping slash) | **f1–f5** (wind-up and raise) | f6 onset (sword blur); **f7–f15 heavy trail**, still ≈1.5–2× baseline at f15 | **None clean.** Contact (≈f7–f9) is fully inside the trail. | **None clean.** The trail persists to the last frame. |
| `Melee2` (overhead chop) | **f1–f3**. f4–f7 show a thin sword blur in some rows (r2–r5). | **f8–f11 heavy**; f12 transitional | **None clean.** Contact (≈f8–f9) carries the trail. | f13–f15 near-clean in r0, r1, r2, r6 and r7; faint wisps remain in r3–r5. |

**Correction to §4 / §6:** "use frames ≈1–6" was wrong. Frame 6 is already the trail onset in `Melee`, and neither clip has a clean contact frame in any direction.

**Can clean-frame selection convey preparation, contact and recovery?**
- **Preparation: yes.** `Melee` f1–f5 or `Melee2` f1–f3 work.
- **Contact: no.** Every contact pose includes the trail.
- **Recovery:** `Melee` has none clean; `Melee2` f13–f15 is clean in about 5 of 8 rows only.

So a clean-frame attack would be wind-up → *(no contact pose)* → partial recovery or idle. That is the "incomplete attack followed by idle" case you flagged, and it is **not adequate** as an honest attack presentation.

### 9.3 Rendered comparison against the real P007 sword arc [Rendered]

The disposable probe draws the **actual** P007 sector (`combat_sector.gd`, 110°, 1.4 m) under each frame. Screenshots `01`–`09` are in `…\scratchpad\e1_spike\shots\`.

- **Row-to-direction mapping is not established.** From the idle poses, r2 looks like a back view (facing up-screen) and r6 a front view (facing the camera), suggesting rows run counter-clockwise from screen-right. **With that tentative mapping, the swings do not visibly travel along the arc:**
  - `Melee2` r6 (front view; arc toward the camera): the sword and trail sweep **up-right, away from the camera** (`05_melee2_r6_down.png`).
  - `Melee` r5 (arc down-left): the trail sweeps **up-right** (`06_melee_r5_diag.png`).
  - `Melee2` r1 (diagonal) roughly agrees (`04_melee2_r1_diag.png`).

  Either the mapping is wrong for some rows, or the overhead/sweeping arcs read in screen space very differently from the ground-plane hit area at the 52° camera. Both are plausible from stills. **This is the core spatial-honesty risk, and it needs human confirmation with clips playing in motion.**
- **Horizontal offset and in-cell motion.** The figure sits left of its ground marker (cell bbox x ≈ 45–92, centred near x 68, not 64). `Rolling` moves the body around within the cell (`07_roll_r0.png`). Ground contact would need per-clip, and possibly per-frame, offsets.
- **Baked shadow vs scene light.** The baked shadow falls lower-right while the P007 sun casts placeholder shadows to the left (`01` vs `02`). Alpha-blended sprites cast no scene shadow at all, while P007's placeholders use `alpha_cut` and do. Switching to alpha-cut would turn the soft baked shadow into a hard dark blob.
- **Squashed look.** Under the fixed-Y billboard at 52°, the Knight looks vertically compressed. Placeholders are affected too, but the Knight's wide combat stance exaggerates it.
- **Scale.** At `pixel_size` 0.028 the Knight's footprint and height roughly match the placeholder (`02_stock_scale.png`).
- **Roll.** It is a distinct, readable full roll, but its 15 frames must compress into P007's 0.20 s dodge.

## 10. Beetle — rendered check [Rendered]

Screenshot `08_beetle_phases.png` shows four rows (down/left/right/up) × idle, aim, commit, strike and after, with the **real** 90°/1.8 m telegraph in its P007 colours. `09_beetle_diagonal.png` shows a true down-right strike with the sprite snapped to the "right" view.

- **Warning vs strike.** Idle and aim (attack frame 0) are visually identical. Commit (anticipation frame 1) differs only slightly. Strike (frame 2) is somewhat clearer: mandibles forward. "After" looks like idle. At P007's camera, **the existing floor telegraph, not the sprite, carries warning and commitment.**
- **Diagonals.** The right view is visibly 45° off the down-right telegraph. It is readable only because the telegraph is present.
- **Scale and anchor.** At `pixel_size` 0.025 the beetle is about 1.2 m long. The documented (32, 60) anchor puts the feet near the ground marker. Alpha-blended, so no scene shadow.
- **Candidate visual-only workarounds (not implemented, not approved):**
  - Warning: a brief rear-up offset or squash/stretch on the sprite at commit, and a tint pulse through the windup.
  - Strike: hold the strike frame across the 0.15 s, plus a small lunge offset (visual only, returning to the authoritative position).
  - Recovery: keep P007's recovery tint and hold the attack's last frame, not idle.
  - Direction: keep the floor telegraph as the authoritative direction cue.

  None changes enemy behaviour, timing or geometry.

## 11. RGS_Dev Animated 2D Top Down Character — listing and acquisition

| Item | Finding |
|---|---|
| Listing | https://rgsdev.itch.io/free-animated-2d-top-down-8-directions-character-warrior-by-rgsdev ("Animated 2D Top Down Character", RGS_Dev), checked 2026-12-03 |
| Edition / price | Free, name-your-own-price. The purchase page offers **"No thanks, just take me to the downloads"** (verified in browser). One file: **`2D Top Down Character by RgsDev.zip`, 179 MB**. |
| License [Listing] | Use and modify for commercial and non-commercial games; **"don't resell or redistribute this asset, even modified."** No attribution requirement stated. No statement on team, collaborator or private-repository sharing. |
| Repository | **Treat like SmallScaleInt: keep out of version control.** Each collaborator downloads their own free copy. |
| Advertised contents [Listing] | 8 directions, 1024×1024 frames. Idle; idle with sword and shield; walk; walk with sword and shield; run; attack; defending; taking damage; death; roll forward. Made in Blender. "No generative AI" tag. |
| Not advertised | **Backward locomotion and strafing are not listed.** Frame counts, layout, shadows and baked effects are not stated. |
| Acquisition | **Not acquired.** It requires a manual download (scripted downloads are denied in this session). |

**Implication before inspection [Estimate]:** for presentation priority 2 (independent movement and facing), RGS_Dev appears to lack backward and strafe clips. Walk-while-facing-away would play a forward walk in the facing direction, which is exactly the P007 ambiguity being tested. If its attack has no baked trail it may win on priority 1 (honest attack) and lose on priority 2.

## 12. Player candidate comparison (current evidence)

| Priority | SmallScaleInt HD Knight | RGS_Dev Animated (not yet inspected) |
|---|---|---|
| 1. Spatially honest attack | **Poor.** Both melee clips carry baked trails through contact; no clean contact pose; rendered swing direction disagrees with the arc in 2 of 3 tested rows under the tentative mapping. | Unknown: one "attack" listed; baked effects unknown. |
| 2. Independent movement and facing | **Strong:** run-backwards, strafe L/R and walk/run in 8 directions [Archive]. | **Likely weak:** no backward or strafe advertised. |
| 3. Cardinal/diagonal coverage | 8 rows × 15 frames for every clip [Archive]; mapping unverified. | 8 directions advertised. |
| 4. Licensing / collaborators | Commercial OK; no raw redistribution; keep local. | Same in substance; keep local. |
| 5. Integration simplicity | Uniform 15×8 grid, but no timings and per-clip offsets needed. | 179 MB of 1024² frames; must downsample; layout unknown. |
| 6. Attractiveness | Good HD render quality. | Advertised as high-resolution. |

**Significant trade-off:** the Knight is strong exactly where RGS_Dev appears weak (independent movement), and weak exactly where the presentation test matters most (an honest attack).

## 13. Recommendation and simplification [Estimate]

**Enemy: Cole Foster stag beetle** remains the recommendation. Its archive suitability is confirmed and the rendered check is consistent with it. Presentation relies on P007's telegraph plus the visual-only cues in §10.

**Player: do not adopt the Knight's melee clips.** Two bounded options; pick one:

1. **Inspect RGS_Dev (≤1 h after a manual download).** Proceed only if its attack has a clean anticipation, contact and recovery that can be aligned with the arc. Accept that backward and strafe are missing, and record it as an E1 limitation.
2. **Simpler presentation (recommended if RGS_Dev fails or is skipped).** Use the Knight for idle, walk/run, run-backwards, strafe, roll, hurt and death only. Represent the attack with a minimal honest native cue: the clean wind-up frames (`Melee` f1–f5) for windup, then P007's own geometry-true swing indicator (`SwordArc`, already exactly the 110°/1.4 m sector) as the contact effect, with an explicit "no stock contact pose" limitation. This is still an incomplete swing animation, so it is a **comparison of truthful cues, not of animation quality.** That limitation must be stated in any E1 evaluation.

Do not search further packs. If neither option is acceptable, fall back to P007 placeholders plus improved native cues only.

## 14. Effort and timebox

- Original E1-A1 timebox: 2–4 hands-on hours.
- **Agent effort so far (estimated; not precisely tracked):** about 3–3.5 h in total. About 1.5 h in the first pass (repository, baseline, docs, licensing, archive inspection) and about 1.5–2 h in this follow-up (trail measurement, contact sheets, disposable render probe, listing check, report). Quon's manual download time is not included.
- **Remaining within scope:** the RGS_Dev inspection (≈0.5–1 h after download) would bring A1 to about 4–4.5 h, at or slightly over the timebox. If it is skipped, choose option 2 above.
- **E1-A2 estimate (unchanged in shape):** ≈4–8 dev hours for the two read-only visual adapters, A/B toggle and adapter-isolation check. Add ≈1–2 h if per-clip Knight offsets and beetle visual-only cues are included.

## 15. Disposable probe — what was and was not done

- **Where:** a scratch copy of the project (`project.godot`, `icon.svg`, `game/`) in the session scratch folder, plus copies of six test sheets. **Nothing was added to or changed in the repository's game files; no assets entered version control.** The downloaded example project's scripts were **not run**.
- **Scripts:** `spike_pass1.gd` and `spike_pass2.gd` (scratch only). They instance the unchanged `p007_combat_foundation.tscn`, disable processing on the King and enemy so gameplay does not run, and add `Sprite3D` visuals, labels and copies of the existing floor indicators. No gameplay value, collision, geometry, camera or tuning changed.
- **Not tested:** animation playback in motion, phase synchronization while gameplay runs, focused backward/strafe selection, input, and physical controllers.

## 16. Manual inspection still required (updated)

1. Open `…\scratchpad\previews\knight_Melee_contact.png` and `knight_Melee2_contact.png`, and the renders `04`–`06`. Confirm or reject the conclusion that no clean contact pose exists and that the swing direction disagrees with the arc.
2. Decide between §13 options 1 and 2.
3. If option 1: download `2D Top Down Character by RgsDev.zip` (179 MB) from the listing in §11 via "No thanks, just take me to the downloads" into a folder outside the repository, then provide the path.
4. In E1-A2 (if approved), with clips playing in motion: Knight row-to-direction mapping; the beetle's warning versus strike with and without the §10 cues; diagonal approaches; recovery versus idle; baked shadow; ground contact during the roll.

## 17. Repository state after this pass

- Branch `investigation/e1-a1-asset-suitability`. Nothing staged or committed.
- Modified: `AGENTS.md`, `docs/GOLDKING_DECISION_LOG.md`, `docs/GOLDKING_GAMEPLAY_FOUNDATION.md`, `docs/working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md`.
- Untracked: `docs/working/GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md`.
- Validation: no repository code or scene changed in this pass, so the regression suites were **not re-run**. The §8 results stand.

---

# Final pass and A1 closeout (2026-12-03)

Quon reviewed the follow-up and agreed that the Knight's clean-frame melee workaround is inadequate. §9's corrected frame findings and the static renders stand. Correction to the §9.3 framing: the Knight's apparent swing-vs-arc mismatch is **not** established as inherent to the artwork, because its row-to-direction mapping is unverified. The **established** Knight problems are the baked trails and the lack of any clean contact frame.

This pass made one bounded inspection of RGS_Dev. **The asset-selection investigation closes here.**

## 18. RGS_Dev — archive findings [Archive + Viewed]

| Item | Finding |
|---|---|
| File | `2D Top Down Character by RgsDev.zip`, 187,851,253 bytes; Quon downloaded it to `workspace/Asset_Pipeline_MEP_Assets/` (outside the repository) on 2026-12-03 |
| SHA-256 | `dd831187c5e4e9b6951bd3d91caef2504d0bcfdd5de0e02b14f009c75a28e386` |
| Contents | `Character/` with 10 folders of per-frame 1024×1024 RGBA PNGs (dated 2021-04), `public-license.txt`, and two `.url` shortcut files (not opened). 638 entries. |
| License (`public-license.txt`) | Credits Raphael Gonçalves (RGS_Dev). It says "Public domain and free to use on whatever you want, personal or commercial", credit not required, modification allowed. It **also** says "Please, don't resell or redistribute this asset, even modified." **These statements conflict.** Treat it as restricted: no redistribution, so keep it out of version control. |
| Direction naming | Every file is named by direction: `up`, `upRight`, `right`, `downRight`, `down`, `downLeft`, `left`, `upLeft`. **The direction mapping is explicit**, unlike the Knight's. |
| Figure in frame | About 116×156 px inside a 1024×1024 canvas. Feet near y ≈ 578, centred near x ≈ 490. Cropping a region of about 400×400 at (290, 300) is enough. Steep top-down low-poly 3D render. |
| Baked shadow | Long, soft shadow cast **up-left**, about 1.5–2× the figure's length. Close to P007's sun direction (placeholder shadows fall left), unlike the Knight's lower-right shadow. It is visually prominent. |
| Baked attack effects | **None.** No slash trail in any frame or direction. |

### 18.1 Coverage matrix (frames per direction; all 8 directions present)

| P007 need | Actual folder / frames | Honest? | Notes / workaround |
|---|---|---|---|
| Idle | `Idle Sword And Shield` (6); also `Idle No Weapon` (6) | Yes | — |
| Forward locomotion | `Walk Sword And Shield` (6). `Run No Weapon` (8) has **no sword or shield**. | Yes (walk) | No armed run. Use the armed walk at a faster playback rate at 5 m/s. Foot sliding is a human-review item. |
| **Backward locomotion** | **None** | **No** | See §19. |
| **Strafing** | **None** | **No** | See §19. |
| Attack | `Attack Sword And Shield` (9): f0 ready, f1–f3 wind-up, **f4–f5 contact (sword extended in the named direction)**, f6–f8 recovery to ready | **Yes** | Map wind-up to f1–f3 across 0.08 s (only 1–2 visible), active to f4–f5 across 0.12 s, recovery to f6–f8 across 0.20 s. No trail. |
| Dodge | `Roll Forward Sword And Shield` (13) | Yes: distinct in-place tumble | Compress into 0.20 s. Forward-only roll; a dodge away from the facing direction rolls "forward" in the travel direction only if the visual faces the travel direction during the dodge (visual-only choice). |
| Hurt | `Damage Weapon And Shield` (9) | Yes | Overlay; no stun implied. |
| Defeat | `Death` (11) | Yes | — |
| Block | `Defending` (4) | Not needed | P007 has no block; do not use. |

## 19. Missing backward / strafe — effect on evaluating opponent-focused movement

- **Mode A** (movement-based facing): facing always equals travel direction, so the forward walk is honest. **No effect.**
- **Mode B** (focused): facing stays on the opponent while the King may move away or sideways. RGS_Dev has only a forward walk, so retreating would show a **forward walk while sliding backward**, and strafing a forward walk sliding sideways. That is a known foot-sliding artifact in exactly the focused-retreat situation P007 Iteration 1 highlighted.
- **Cheap visual-only mitigation (candidate, not implemented):** when the movement direction opposes facing, play the armed walk **in reverse frame order** (a common backward-walk approximation; no artwork editing). For sideways movement, play the walk slowly or hold the armed idle. Both still slide somewhat.
- **Conclusion:** missing clips **do not prevent** a fair E1 comparison of attack readability, warnings, dodge and hit/whiff. They **limit** conclusions about focused retreat and strafe readability: any E1 finding about focused backward movement must be reported as affected by this artifact.

## 20. Rendered compatibility check [Rendered — static stills only]

Disposable probe pass 3 (`spike_pass3.gd`, scratch only). Unchanged P007 scene, camera, arena and light; gameplay nodes disabled; real 110°/1.4 m sector drawn under each frame. Screenshots `10`–`15` in `…\scratchpad\e1_spike\shots\`.

| Check | Observation |
|---|---|
| Attack vs arc | **Contact frames f4–f5 put the sword inside the real arc** for `left` (`13`), `downRight` (`11`) and `upRight` (`14`). For `down` (`12`) contact is **weak**: the sword points along the camera axis and the shield occludes it. Expect the same, unverified, for `up`. |
| Phases | Wind-up (f2), contact (f4–f5) and recovery (f7) are visually distinct in the tested diagonal and horizontal directions. |
| Scale | At `pixel_size` 0.0103 the figure is about 1.2 m, slightly smaller than the placeholder. Tunable (`10_rgs_scale.png`). |
| Ground contact | Feet sit on the ground marker with the (290, 300, 400, 400) crop and a 78 px centre-to-feet offset. Minor in-frame drift during recovery and the roll. |
| Roll | Distinct, in-place tumble (`15`); no travel within the cell. |
| Shadow | Prominent up-left baked shadow; no scene shadow (alpha-blended). Its direction agrees with P007's sun better than the Knight's does. |
| Squashed look | Less noticeable than with the Knight (steeper source angle). |

**Not tested:** any playback in motion, phase sync with running gameplay, focused movement, input or controllers. **No human has viewed these renders; no playtest has been run.**

## 21. Final recommendation

**Recommended E1 kit**

- **Player: RGS_Dev Animated 2D Top Down Character** (free; kept local; not committed). It beats the Knight on the top priority, a spatially honest attack: clean anticipation, contact and recovery with no baked effects, an explicit direction mapping, and contact frames that render inside P007's arc. Manageable limitations:
  - no backward or strafe clips (§19);
  - no armed run;
  - weak down/up contact readability;
  - a prominent baked shadow;
  - a generic hooded-adventurer look, which is not GoldKing character art and implies nothing about final art.
- **Enemy: Cole Foster stag beetle** (CC0; may be committed). Keep P007's floor telegraph as the truthful direction and timing cue, and add visual-only cues (§10): rear-up/squash plus a tint pulse at commit, a held strike frame with a small visual-only lunge offset, the recovery tint, and holding the last attack frame. No change to movement, collision, attack behaviour or timing.

**Fallback (only if E1-A2 in-engine review rejects RGS_Dev; do not implement now):** no further pack search. Use the Knight for idle, walk/run, run-backwards, strafe, roll, hurt and death, with clean wind-up frames (`Melee` f1–f5), and P007's own geometry-true `SwordArc` as the contact cue. A simple independent weapon visual (a flat quad or mesh sword swept along the true arc during ACTIVE) is inexpensive, but it would float over a body that is not swinging. **Limits on E1 conclusions under the fallback:** E1 could compare the truthfulness of cues (direction, timing, area), but **not** whether a convincing character swing improves readability or feel. Any "attack feel" or "responsiveness" rating would be confounded by the missing contact pose.

## 22. Collaborator access — minimal lawful local setup (proposal; not implemented)

- **Restricted art (RGS_Dev; Knight if used):** each developer downloads their own free copy from the creator's itch.io page into a **git-ignored local folder** inside the project (e.g. `assets_local/`; the ignore rule would be added in E1-A2).
- The repository holds only:
  - a short manifest (source URL, exact file name, SHA-256, license summary, date checked);
  - the visual adapter code, which **falls back to the existing placeholders when the folder is absent**, so the repository stays fully usable without restricted art.
- **No restricted raw or derived art is committed.** That includes contact sheets, cropped frames, generated `SpriteFrames` or `.import` outputs for those files, and screenshots.
- **CC0 beetle:** the selected sheet and `atlas.json` may be committed with its `LICENSE.txt` (optional; it can also stay local for consistency).
- **Not resolved by separate downloads:**
  - whether builds containing restricted sprites may be shared with external playtesters;
  - whether a private shared repository counts as "redistribution";
  - the RGS_Dev license's internal contradiction.

  The only clean resolution is written confirmation from each creator. Contacting them is Quon's decision; nothing has been sent. No installer or asset-management tooling is proposed.

## 23. Revised E1-A2 scope and effort [Estimate]

**Scope (requires approval):**
- One disposable test scene instancing the unchanged P007 scene.
- Two read-only visual adapters (King → RGS_Dev frames by `facing_index`, attack phase and dodge state; enemy → beetle by `state`, `committed`, `strike_dir`), plus the §10 beetle cues and the §19 reverse-walk mitigation.
- A key to toggle placeholder vs stock under identical mechanics, keeping P007's floor cues.
- The `assets_local/` ignore rule, a manifest and placeholder fallback.
- One automated check that the adapters never write gameplay state; existing P007 tests run unchanged.

**Effort:** ≈5–9 dev hours. That is the earlier 4–8 h, plus about 1 h for the beetle cues and reverse-walk choice, and minus the per-clip offset work the Knight would have needed. Human evaluation sessions are not included.

## 24. Manual Godot inspection still required (E1-A2, with animation in motion)

1. RGS_Dev attack playback at P007's real 0.08 / 0.12 / 0.20 s phases in all 8 directions, especially `down` and `up` contact readability.
2. Walk speed versus 5 m/s foot sliding; reverse-walk while focused and retreating; strafe sliding.
3. Roll compressed to 0.20 s: is it distinct from walking, and does it read in the dodge direction?
4. Baked shadow prominence and whether it distracts from the enemy telegraph.
5. Beetle: warning versus strike with and without the §10 cues; diagonal approaches; recovery versus idle.
6. Scale of both sprites against the 0.45 m-radius capsule and the 1.4 m / 1.8 m arcs.
7. Physical keyboard and controller input. Not tested at any point in A1.

## 25. Effort: actual versus estimated

- **Timebox:** 2–4 hands-on hours.
- **Agent effort (estimated; not precisely tracked):** about 4–4.5 h in total. First pass about 1.5 h, follow-up about 1.5–2 h, final pass about 1 h. Quon's manual downloads and reviews are excluded.
- A1 therefore ran **at or slightly over** the upper end of the timebox. Main causes:
  - the stop-and-resume cycle around manual downloads;
  - the extra Knight re-inspection after the misleading baked trails were found;
  - the third candidate.

  No further asset investigation is planned without separate approval.

## 26. P006 intermittent regression check — clarification

- **Observed (this investigation, §8):** `tests/p006_regression.gd`, check "Space swings the sword and opens the chest; nothing else happens", **failed in 2 of the first 3 runs** (160/161) and passed in 1. All other P006 checks passed.
- **Rerun (final pass):** 5 consecutive runs all passed 161/161. In total: 2 failures in 8 runs, always on the same check.
- **Does it predate this investigation?** Yes, as far as can be determined. `git diff main -- game tests project.godot` is empty: this branch changes only documentation, so the same gameplay and test code fails or passes on `main` (`9db2050`). The P007 closeout recorded 696/0 across P003–P007 on macOS (`2ef4674`); this flake was observed on **Windows** (Godot 4.7.2, headless). It is likely a timing-sensitive input check that varies by platform or load, but that is **unverified**: it was not investigated or fixed, as that is out of A1 scope.
- **Baseline status:** P006 is **not a clean regression baseline** on this machine. Treat a single P006 failure on that check as a known flake until it is investigated separately.

## 27. Repository status at closeout

- Branch `investigation/e1-a1-asset-suitability` (from `main` @ `9db2050`). **Nothing staged, committed, merged or pushed.**
- Modified: `AGENTS.md`, `docs/GOLDKING_DECISION_LOG.md`, `docs/GOLDKING_GAMEPLAY_FOUNDATION.md`, `docs/working/GOLDKING_COMBAT_INTERACTION_WORKING_v0.1.md`.
- Untracked: `docs/working/GOLDKING_E1_A1_ASSET_SUITABILITY_WORKING_v0.1.md` (this file).
- No game, test, scene or asset file changed. No third-party art entered the repository.
- Scratch-only, outside the repository: the extracted archives, contact sheets, the disposable probe project (`e1_spike/`, scripts `spike_pass1–3.gd`) and screenshots `01`–`15`.
- Validation: P003 114/114, P004 71/71, P005 84/84, P007 266/266 (§8); P006 161/161 in 6 of 8 runs, with 2 failures on one check (§26).
- This section records the A1 closeout. E1-A2 (approved 2026-12-03) added game and test files; see §28.

## 28. E1-A2 implementation and loading correction

**What exists:**
- **Scene:** `game/prototypes/e1/e1_presentation.tscn`. It instances the unchanged P007 scene and adds two read-only adapters: `e1_king_visual.gd` (RGS_Dev, local-only) and `e1_beetle_visual.gd` (CC0 beetle; the sheet and its `LICENSE.txt` are included in the E1 implementation commit, `game/prototypes/e1/beetle/`).
- **Toggle:** F7 switches between placeholder and stock art and restarts the attempt.
- **Check:** `tests/e1/e1_presentation_check.gd`. It verifies:
  - identical per-tick gameplay with and without the adapters;
  - that the frames shown follow the real phases;
  - that the toggle and the missing-art fallback work.

  It sits in `tests/e1/` because P007's historical-script guard scans top-level `tests/` for the `dodge` and `target_focus` actions. P007 was not changed.

**Loading correction:** the King adapter originally decoded all 432 source frames (1024² PNG, cropped and halved to 200²) on every scene load. Retry and F7 reload the scene, so each one stalled.

The adapter now keeps the decoded textures in a static, in-memory, per-process cache keyed by asset folder.
- Nothing is written to disk.
- A failed load is not cached, so the placeholder fallback is unchanged.
- Frame selection and timing code are unchanged.

**Measurements** [Measured: Windows, Godot 4.7.2, windowed 1280×720, disposable scratch script; Retry and F7 sent as real input events; time from input to the new scene being ready]:

| | Before the cache | With the cache |
|---|---|---|
| Cold first load | 4.7 s | 4.7 s (unchanged; the first load still decodes) |
| Retry (R) | 4.3–4.8 s each (5 runs) | 29–41 ms |
| F7 switch | 4.4–5.4 s each (6 runs) | 38–43 ms |
| Godot texture memory after load | 172.8 MB | 172.8 MB |
| Process working set after cold load | 604 MB | 604 MB |
| Working set after reloads | 737–738 MB (transient double allocation during re-decode) | 605–607 MB |

- **Memory growth** (soak: 40 Retries plus 40 F7 switches with the cache):
  - Godot static memory 92.1 → 92.2 MB.
  - Texture memory flat at 172.8 MB.
  - Object count flat at 2080.
  - Process working set 604 → 617 MB (about 0.15 MB per reload, levelling off during the F7 phase). No continued growth in Godot-tracked memory. The small working-set drift was not investigated.
- **Memory cost:** about 167 MB of texture memory for the King frames. This is the same as before; the cache keeps it alive between reloads instead of reallocating it.

**Validation after the cache** (unchanged execution method: headless, real time, sequential, Windows):
- E1 check 17/17.
- P003 114/114, P004 71/71, P005 84/84, P006 161/161, P007 266/266.
- The P006 intermittent check (§26) did not recur in this run, or in the previous E1-A2 run. It is **not** classified as resolved.

**Remaining limitations:**
- The first load of a session still freezes the window for about 4.7 s, with no loading message.
- The art is decoded even when the session starts in PLACEHOLDER.
- The cache lasts for the running game process only. Each new run from the editor pays the cold load once.

## 29. E1-A2 manual inspection guide (technical and visual acceptance; not a controlled A/B evaluation. E1-A3 was later omitted, §31)

**Setup:**
1. For the stock King, install the RGS_Dev art as described in `assets_local/README.md`.
2. Without it, the scene still runs. The label then reads "King art not found: placeholder King", and only the beetle is stock.

**Launch:** Godot 4.7.2 → open the project → FileSystem → `game/prototypes/e1/e1_presentation.tscn` → open it → **Run Current Scene (F6)**.
- Do not use Run Project (F5); that runs the main scene.
- Command-line equivalent: `<godot> --path . res://game/prototypes/e1/e1_presentation.tscn`.
- Expect a freeze of about 5 s on first load while the King frames decode. Retry and F7 are then near-instant.

**Controls** (unchanged P007 bindings; no mouse input):

| Action | Keyboard | Controller |
|---|---|---|
| Move | WASD / arrow keys | Left stick |
| Attack | J / Space | X (west) |
| Dodge | Left Shift | B (east) |
| Retry (restart attempt) | R | Back |
| Target focus (Mode B only) | Tab | RB |
| Switch Mode A ↔ B (restarts) | F2 | — |
| Switch presentation STOCK ↔ PLACEHOLDER (restarts) | F7 | — |
| Debug text overlay (phases, timers, enemy state, distances) | F3 | — |
| Hold or release the enemy | F4 | — |

**Telling the conditions apart:**
- The bottom-right label shows the presentation: `Presentation: STOCK` or `Presentation: PLACEHOLDER`.
- The top-left label shows the interaction mode:
  - `Mode A: original free facing`;
  - `Mode B: target focus Tab / RB - focus off / FOCUS ON`. While focused, a ring and marker appear on the enemy.
- Each completed attempt prints one result line, including `controls A/B`, to the Output panel.
- F2, F7 and Retry all restart the attempt, so a condition never changes mid-attempt. Mode and presentation each persist across Retry.

**Checklist** (record pass, concern or fail with a note; run in STOCK, and spot-check PLACEHOLDER for comparison):
1. **Cardinal and diagonal movement:** all 8 facings show the right-facing sprite. Note foot sliding against the 5 m/s move speed.
2. **Focused retreat and lateral movement:** in Mode B with focus on, back away from the beetle (the walk should play reversed) and circle it sideways (strafe sliding is expected; is it acceptable?).
3. **Attack preparation, contact and recovery:** with F4 holding the enemy, swing in all 8 directions. Do wind-up, contact and recovery read as separate beats? F3 shows the actual phase.
4. **Attacks toward and away from the camera:** pay particular attention to the `down` contact frame (known weak; §20) and to `up`.
5. **Dodge animation and actual displacement:** does the roll read in the dodge direction? Does the sprite travel with the real 1.75 m / 0.20 s displacement, without lagging or overshooting?
6. **Hit versus miss feedback:** compare swings that connect (flash, health pip) with near misses. Does the art suggest contact on a miss, or the reverse?
7. **Beetle warning, active strike and recovery:**
   - Aiming (frame 0) versus committed (rear-up and tint pulse).
   - Strike lunge.
   - Recovery hold versus idle.
   - Diagonal approaches show the nearest cardinal view.
8. **Visual agreement with attack geometry:** compare the drawn sword swing with the 110° / 1.4 m arc, and the beetle's strike with its 90° / 1.8 m floor telegraph. P007 draws both during play; F3 adds the phase and state text.
9. **Retry and F7 responsiveness:** after the first load, Retry and F7 should feel instant. Repeat several times and note any hitch.

Also note any physical keyboard or controller issue. Real devices have not been tested at any point in E1.

# E1 acceptance and closeout (2026-12-04)

## 30. Human visual inspection (2026-12-04)

- **Tester:** Quon (developer).
- **Purpose:** human visual acceptance of E1-A2 using the §29 checklist. This was **not** a formal controlled A/B gameplay test. No attempt counts, timings, enjoyment ratings or counterbalanced comparisons were recorded, and none are implied.
- **Scale:** Good / Acceptable, as reported by the tester.
- **Recording conventions:**
  - Observations are the tester's reports.
  - *Possible explanations* are the agent's hypotheses. They are unverified and are not findings.

| # | Item | Rating | Observed (tester report) | Possible explanations (unverified) |
|---|---|---|---|---|
| 1 | Movement | Good | All eight displayed directions work as expected. Movement feels snappy and potentially restricted to eight directions. The character appears continuously defensive, with a raised shield and small steps. | The art has eight drawn directions (`facing_index` snaps to 8), so displayed facing is 8-way. Whether actual movement is restricted to 8 directions is **not established**: P007 reads an analog input vector. Keyboard input produces only 8 directions by nature. The defensive look comes from the chosen "Sword And Shield" clips. |
| 2 | Focused retreat | Good | Reversed walking communicates retreat adequately. Foot movement appears to slide or mismatch actual movement speed. Optional engagement and disengagement of opponent focus was appreciated. | The walk-cycle rate is a visual adapter setting scaled to speed (§28). Sliding may come from that playback rate rather than the movement speed. It does **not** establish a movement-speed defect. |
| 3 | Focused strafing | Acceptable | A dedicated strafe animation was not considered necessary for the current experience. | — |
| 4 | Sword animation | Acceptable | Simple and somewhat clunky, but substantially better than the original prototype presentation. Preparation is difficult to recognize. The relatively fast recovery was not problematic. | P007's wind-up lasts 0.08 s, so frames 1–3 are each shown for about one or two rendered frames. It is unverified whether the art or the timing limits recognition. |
| 5 | Camera-facing attacks | Good | — | Note that §20 had flagged `down` contact as weak in static stills; it was not reported as a problem in motion. |
| 6 | Dodge | Acceptable | Evasion worked when used, but the predictable single-enemy encounter did not create much need for it. A backstep is preferred over rolling for future investigation. The roll animation appears too fast. | The 13-frame roll is compressed into P007's 0.20 s dodge (§24). |
| 7 | Enemy readability | Acceptable | — | — |
| 8 | Spatial honesty | Good | — | — |
| 9 | Loading and switching | Good | Presentation switching worked well. The improved presentation was preferred over the original placeholders. | — |

**General impression (tester):** the animated characters improve perceived readability and make the experience feel closer to a real game. Considerable development remains necessary.

**Summary:** five Good, four Acceptable, no blocking issues reported. Physical controller use was not separately reported.

**Future investigation candidates** (not approved mechanics; not authorized by this record):
- a backstep as an alternative to the roll;
- relaxed locomotion for exploration (as opposed to the constant defensive stance);
- clearer attack preparation;
- movement responsiveness, including whether movement is or should be restricted to eight directions.

## 31. E1 closeout

**Outcome:** E1 is **accepted for its intended minimum-presentation purpose, with limitations**. Decision Log, 2026-12-04, *Minimum Evaluable Presentation Acceptance & Working Baseline*:
- The E1 presentation scene (`game/prototypes/e1/e1_presentation.tscn`) is the primary working baseline for subsequent combat development.
- The original P007 placeholder presentation is retained, through F7 and the missing-art fallback, as a fallback and diagnostic reference.

**E1-A3 was intentionally omitted** by the 2026-12-04 decision. No controlled presentation comparison was run. Presentation improvements have **not** been quantitatively validated. E1 does not validate P007's combat mechanics and does not finalize any temporary asset.

**Evidence retained in this document:**
- **A1:**
  - archive, license and provenance findings (§§3–4, 11, 18);
  - Knight rejection (§9);
  - candidate comparison (§12);
  - render evidence (§§10, 20);
  - recommendation (§21);
  - collaborator-access limits (§22).
- **A2:**
  - implementation and gameplay-isolation check (§28);
  - loading correction, and the 80-reload soak: Godot-tracked memory flat, process working set +13 MB;
  - inspection guide (§29) and inspection (§30).
- **Final automated validation** (§28; Windows, Godot 4.7.2, headless, real time, sequential):
  - E1 17/17;
  - P003 114/114, P004 71/71, P005 84/84, P006 161/161, P007 266/266.

**Known limitations carried forward:**
- **First-load freeze:** about 4.7 s on the first load of each run, with no loading message. The art is decoded even when a run starts in placeholder mode.
- **Working-set drift:** a small, uninvestigated drift (about 0.15 MB per reload).
- **RGS_Dev art:**
  - no backward, strafe or armed-run clip;
  - weak down/up contact in stills;
  - prominent baked shadow;
  - generic, non-GoldKing look.
- **Restricted art:** RGS_Dev is local-only (`assets_local/`, git-ignored). Builds containing it must not be distributed. Collaborator licensing questions in §22 remain unresolved; separate downloads do not settle them.
- **P006 flake:** the intermittent P006 check (§26) remains **unresolved**. It did not recur in the two E1-A2 runs, which is not evidence of a fix.

**Next planning priority:** Checkpoint B — Core Combat Refinement, planned in the Creative Director conversation. Its scope and implementation are **not approved**. No P008, multiple-enemy development or First Integrated Playable scope is authorized.

**Document status:** this file keeps its A1 filename for reference stability. It is the single E1 record (A1, A2 and closeout). No further E1 work is planned in it.
