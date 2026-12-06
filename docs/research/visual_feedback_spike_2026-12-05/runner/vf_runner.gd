extends SceneTree
## TEMPORARY Visual Feedback spike runner (scratch workspace only; not for the repository).
## Loads the unchanged P007 scene windowed, sets a facing, performs one attack, and on the first
## ACTIVE tick samples state, pauses, waits for the next finished frame, captures it, re-samples.
## Usage: <godot> --path . --resolution 1280x720 --fixed-fps 60 --script res://_spike/vf_runner.gd
##        -- --cond=clean|defect --dir=up|right|downleft --id=<neutral id> --out=<dir> --priv=<dir>

const P007 := "res://game/prototypes/p007_combat_foundation.tscn"
const PLACEHOLDER_KING := "res://game/player/placeholder_king.svg"
const MOVES: Array[String] = ["move_left", "move_right", "move_up", "move_down"]
const PHASES: Array[String] = ["IDLE", "WINDUP", "ACTIVE", "RECOVERY"]
const ACTIVE := 2
const DEFECT_OFFSET_DEG: float = 90.0
const FACING_TICKS: int = 6
const SETTLE_TICKS: int = 30
const DIRS: Dictionary = {
	"up": Vector2(0.0, -1.0),
	"right": Vector2(1.0, 0.0),
	"downleft": Vector2(-0.70710678, 0.70710678),
}

var args: Dictionary = {}
var tick: int = 0
var trace: Array = []
var priv: Dictionary = {}
var _done: bool = false


func _initialize() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv: PackedStringArray = a.trim_prefix("--").split("=", true, 1)
		if kv.size() == 2:
			args[kv[0]] = kv[1]
	create_timer(30.0, true).timeout.connect(func() -> void:
		if not _done:
			_fail("watchdog: run did not finish within 30 s"))
	_run()


func _fail(msg: String) -> void:
	_release_all()
	paused = false
	print("VF FAIL ", msg)
	_done = true
	quit(2)


func _release_all() -> void:
	for action: String in MOVES + ["attack"]:
		Input.action_release(action)


func _hold(v: Vector2) -> void:
	for action: String in MOVES:
		Input.action_release(action)
	if v.x > 0.0: Input.action_press("move_right", v.x)
	if v.x < 0.0: Input.action_press("move_left", -v.x)
	if v.y > 0.0: Input.action_press("move_down", v.y)
	if v.y < 0.0: Input.action_press("move_up", -v.y)


func _sample(root: Node, k: Variant, e: Variant) -> Dictionary:
	var cam: Camera3D = root.get_node("Camera")
	return {
		"physics_frames": Engine.get_physics_frames(),
		"frames_drawn": Engine.get_frames_drawn(),
		"script_tick": tick,
		"attack_phase": PHASES[k.attack_phase],
		"attack_elapsed": snappedf(k.attack_elapsed, 0.00001),
		"attack_dir": [snappedf(k.attack_dir.x, 0.0001), snappedf(k.attack_dir.z, 0.0001)],
		"facing_index": k.facing_index,
		"facing_dir": [snappedf(k.facing_dir.x, 0.0001), snappedf(k.facing_dir.z, 0.0001)],
		"player_position": [snappedf(k.global_position.x, 0.0001), snappedf(k.global_position.y, 0.0001), snappedf(k.global_position.z, 0.0001)],
		"enemy_position": [snappedf(e.global_position.x, 0.0001), snappedf(e.global_position.y, 0.0001), snappedf(e.global_position.z, 0.0001)],
		"enemy_health": e.health,
		"sword_hits": k.sword_hits,
		"camera_position": [snappedf(cam.global_position.x, 0.0001), snappedf(cam.global_position.y, 0.0001), snappedf(cam.global_position.z, 0.0001)],
		"camera_rotation_deg": [snappedf(rad_to_deg(cam.global_rotation.x), 0.01), snappedf(rad_to_deg(cam.global_rotation.y), 0.01), snappedf(rad_to_deg(cam.global_rotation.z), 0.01)],
	}


## Gameplay-relevant fields only (frame counters excluded) for the before/after-capture comparison.
static func _state_key(s: Dictionary, arc_yaw: float) -> String:
	return JSON.stringify([s.attack_phase, s.attack_elapsed, s.attack_dir, s.facing_index, s.player_position,
		s.enemy_position, s.enemy_health, s.sword_hits, s.camera_position, snappedf(arc_yaw, 0.0001)])


func _run() -> void:
	var cond: String = args.get("cond", "")
	var dir_name: String = args.get("dir", "")
	var run_id: String = args.get("id", "")
	var out_dir: String = args.get("out", "")
	var priv_dir: String = args.get("priv", "")
	if cond not in ["clean", "defect"] or not DIRS.has(dir_name) or run_id == "" or out_dir == "" or priv_dir == "":
		_fail("bad arguments %s" % str(args))
		return
	print("VF launch id=%s godot=%s renderer=%s" % [run_id, Engine.get_version_info().string,
		ProjectSettings.get_setting("rendering/renderer/rendering_method")])

	change_scene_to_file(P007)
	for i in 60:
		await process_frame
		if current_scene != null and current_scene.is_node_ready():
			break
	if current_scene == null or current_scene.scene_file_path != P007:
		_fail("scene did not load")
		return
	var root: Node = current_scene
	var k: Variant = root.get_node("King")
	var e: Variant = root.get_node("TrainingEnemy")
	var arc: MeshInstance3D = k.get_node("SwordArc")
	# Restricted-art guard: only the repository placeholder King may be on screen.
	var tex: Texture2D = (k.get_node("Visual") as Sprite3D).texture
	if tex == null or tex.resource_path != PLACEHOLDER_KING or DirAccess.dir_exists_absolute("res://assets_local/rgs_dev"):
		_fail("asset guard: unexpected King texture or restricted art present")
		return
	print("VF scene ready %s" % P007)
	e.held = true

	var swing_started_count: int = 0
	var injected_yaw: Array = []
	k.swing_started.connect(func() -> void:
		swing_started_count += 1
		# Runs after try_attack() has assigned the normal arc yaw, so the offset is added on top.
		var normal: float = arc.rotation.y
		if cond == "defect":
			arc.rotation.y = normal + deg_to_rad(DEFECT_OFFSET_DEG)
		injected_yaw.append([normal, arc.rotation.y]))

	await physics_frame
	# Establish facing: identical input for both conditions.
	_hold(DIRS[dir_name])
	for i in FACING_TICKS:
		await _step(k, e, arc)
	_hold(Vector2.ZERO)
	for i in SETTLE_TICKS:
		await _step(k, e, arc)
	Input.action_press("attack")
	print("VF input attack pressed at script tick %d" % tick)

	var pre: Dictionary = {}
	var post: Dictionary = {}
	var pre_yaw: float = 0.0
	var post_yaw: float = 0.0
	var png_name: String = run_id + ".png"
	var captured: bool = false
	var frames_after: int = -1
	for i in 120:
		await _step(k, e, arc)
		if i == 1:
			Input.action_release("attack")
		if not captured and k.attack_phase == ACTIVE:
			# Resumed from the physics_frame signal: nodes have not run this tick yet, so this state
			# is the one already submitted for drawing. Pausing now keeps it unchanged for the next draw.
			pre = _sample(root, k, e)
			pre_yaw = arc.rotation.y
			paused = true
			await RenderingServer.frame_post_draw
			var img: Image = root.get_viewport().get_texture().get_image()
			post = _sample(root, k, e)
			post_yaw = arc.rotation.y
			# Engine.get_frames_drawn() increments after frame_post_draw fires; confirm on the next
			# iteration that exactly one draw happened since the sample.
			await process_frame
			frames_after = Engine.get_frames_drawn()
			paused = false
			if img == null or img.is_empty():
				_fail("capture returned no image")
				return
			var err: Error = img.save_png(out_dir.path_join(png_name))
			if err != OK:
				_fail("save_png error %d" % err)
				return
			print("VF capture ok %s %dx%d" % [png_name, img.get_width(), img.get_height()])
			captured = true
		if captured and k.attack_phase == 0:
			break
	_release_all()
	for i in 10:
		await _step(k, e, arc)
	if not captured:
		_fail("ACTIVE phase never observed")
		return

	var sync_same: bool = _state_key(pre, pre_yaw) == _state_key(post, post_yaw)
	var drew_after_sample: bool = int(post.frames_drawn) == int(pre.frames_drawn) and frames_after == int(pre.frames_drawn) + 1
	var phys_unchanged: bool = int(post.physics_frames) == int(pre.physics_frames)
	var expected_yaw: float = atan2(-k.attack_dir.z, k.attack_dir.x) + (deg_to_rad(DEFECT_OFFSET_DEG) if cond == "defect" else 0.0)
	var yaw_ok: bool = absf(wrapf(pre_yaw - expected_yaw, -PI, PI)) < 0.0001
	var sync_ok: bool = sync_same and drew_after_sample and phys_unchanged

	var evidence: Dictionary = {
		"run_id": run_id,
		"godot_version": Engine.get_version_info().string,
		"scene": P007,
		"renderer": str(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
		"screenshot": png_name,
		"physics_frame_at_sample": pre.physics_frames,
		"frames_drawn_at_sample": pre.frames_drawn,
		"frames_drawn_at_capture": post.frames_drawn,
		"attack_phase": pre.attack_phase,
		"attack_elapsed_s": pre.attack_elapsed,
		"committed_attack_direction_xz": pre.attack_dir,
		"displayed_facing_index": pre.facing_index,
		"facing_direction_xz": pre.facing_dir,
		"player_position": pre.player_position,
		"enemy_position": pre.enemy_position,
		"sword_reach_m": k.sword_reach,
		"sword_arc_degrees": k.sword_arc_degrees,
		"camera_position": pre.camera_position,
		"camera_rotation_deg": pre.camera_rotation_deg,
		"camera_note": "Camera never yaws (pitch only). Screen right = world +X, screen up = world -Z (away from camera). Directions are [x, z] on the ground plane.",
		"synchronization": "state sampled, game paused, next completed frame captured, state re-sampled" + (" - unchanged" if sync_ok else " - MISMATCH"),
	}
	priv = {
		"run_id": run_id, "condition": cond, "direction": dir_name,
		"swing_started_count": swing_started_count, "arc_yaw_injection": injected_yaw,
		"arc_yaw_at_sample": pre_yaw, "arc_yaw_at_capture": post_yaw, "arc_yaw_expected": expected_yaw,
		"arc_yaw_as_expected": yaw_ok,
		"sync_state_unchanged": sync_same, "sync_frame_drawn_after_sample": drew_after_sample,
		"sync_no_physics_tick_between": phys_unchanged, "sync_ok": sync_ok, "frames_drawn_next_iteration": frames_after,
		"pre": pre, "post": post,
		"final": {"sword_hits": k.sword_hits, "swings": k.swings, "enemy_health": e.health,
			"player_position": [k.global_position.x, k.global_position.z], "attack_dir": [k.attack_dir.x, k.attack_dir.z]},
		"trace": trace,
	}
	_write(out_dir.path_join(run_id + ".json"), evidence)
	_write(priv_dir.path_join(run_id + "_private.json"), priv)
	print("VF result id=%s sync_ok=%s arc_yaw_ok=%s" % [run_id, sync_ok, yaw_ok])
	_done = true
	quit(0 if sync_ok and yaw_ok else 3)


## One physics tick plus a gameplay trace row (no visual fields) for the equivalence comparison.
func _step(k: Variant, e: Variant, _arc: MeshInstance3D) -> void:
	await physics_frame
	tick += 1
	trace.append([tick, k.attack_phase, snappedf(k.attack_elapsed, 0.00001), k.facing_index,
		snappedf(k.attack_dir.x, 0.0001), snappedf(k.attack_dir.z, 0.0001),
		snappedf(k.global_position.x, 0.0001), snappedf(k.global_position.z, 0.0001),
		k.sword_hits, e.health, snappedf(e.global_position.x, 0.0001), snappedf(e.global_position.z, 0.0001)])


func _write(path: String, data: Dictionary) -> void:
	var f: FileAccess = FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		_fail("cannot write %s" % path)
		return
	f.store_string(JSON.stringify(data, "  "))
	f.close()
