# Evaluator prompt (sanitized copy)

**Sanitization:** the only change from the prompt actually sent is the evidence folder's absolute path. It contained a local username, so it is replaced with `<scratch>/vf_spike/evidence`. The rest is verbatim.

**Delivery:** sent on 2026-12-05 as the only instruction to one fresh-context `general-purpose` subagent in Claude Code (Opus 5.5). The subagent did not inherit the implementing session's conversation.

---

You are a visual evaluator for a game-development diagnostics experiment. Your job is to inspect rendered screenshots from a Godot game and decide, for each run independently, whether the on-screen attack indicator agrees with the actual attack direction recorded in the runtime state.

## Strict rules
- Read ONLY files inside this folder: <scratch>/vf_spike/evidence
- Do NOT open, list, or search any other folder (not its parent, not sibling folders, not any repository). Do not run Godot or any scripts. Do not look for source code.
- Use your Read tool to actually view each PNG image. A diagnosis without viewing the image is invalid.
- Judge each run on its own evidence. Do not assume anything about how many runs are faulty; any number from zero to all is possible.

## What is in the folder
For each run there is `<run_id>.png` (a 1280x720 screenshot captured from the running game during the active phase of a sword attack) and `<run_id>.json` (runtime state sampled at the exact moment the screenshot shows).

## Scene vocabulary and the expected relationship
- Fixed elevated camera that only pitches (no yaw). Screen right = world +X. Screen up = world -Z (farther from camera). Screen down = world +Z. Directions in the JSON are given as [x, z] on the ground plane. Because of the camera pitch, ground-plane shapes appear vertically foreshortened.
- The King is the small crowned character near the screen centre. The enemy is the blue figure.
- The **attack indicator** ("sword arc") is a large, translucent pale-yellow fan/wedge on the floor centred on the King's feet, 110 degrees wide and 1.4 m long. It is shown only while an attack is in progress.
- There is also a smaller, more saturated gold wedge at the King's feet (about 30 degrees wide, 0.75 m long): the facing cue, showing the King's displayed facing (`facing_direction_xz`).
- **Expected relationship (correct behaviour):** the centre line of the large attack-indicator fan points along `committed_attack_direction_xz`. A visual defect exists if the fan is visibly centred on a different direction from the committed attack direction.

## Report format
For each run (list them in alphabetical order of run_id), give:
1. run_id
2. Committed attack direction from the JSON, translated to a screen direction
3. Direction the large attack-indicator fan visibly points on screen
4. Verdict: AGREES / DEFECT (misaligned) / INCONCLUSIVE
5. Evidence supporting the verdict (what you saw in the image, and the relevant runtime fields)
6. Confidence (high/medium/low) and any ambiguity or limitation

Finish with a short note on anything that made diagnosis harder (occlusion, foreshortening, HUD overlap, colour similarity, etc.).
