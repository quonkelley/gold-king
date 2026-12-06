extends SceneTree
## Checkpoint B1 checks (Movement & Directional Control): analog travel, normalized diagonals, partial
## input, each candidate profile's measured acceleration, braking and reversal, continuous gameplay
## facing beside P007's snapped compatibility facing, display-direction hysteresis (boundaries,
## wraparound, immediate large turns), isolation of hysteresis and presentation from gameplay,
## P007-identical combat under the Existing profile, focus, scene composition, profile retention,
## missing-art fallback, and walk-phase continuity. Mechanical only; never feel or preference.
##
## Run from the repository root (Godot 4.7.2):
##   <godot> --headless --path . --script res://tests/checkpoint_b/b1_movement_check.gd
## Exit code 0 when every check passes, 1 otherwise. Checks that need the local King art are skipped
## (and reported) when assets_local/rgs_dev is not installed.

const P007 := "res://game/prototypes/p007_combat_foundation.tscn"
const B1 := "res://game/prototypes/checkpoint_b/combat_refinement.tscn"
const Refinement := preload("res://game/prototypes/checkpoint_b/combat_refinement.gd")
const RefinementKing := preload("res://game/prototypes/checkpoint_b/refinement_king.gd")
const RefinementVisual := preload("res://game/prototypes/checkpoint_b/refinement_king_visual.gd")
const CombatKing := preload("res://game/prototypes/p007/combat_king.gd")
const MOVES: Array[String] = ["move_left", "move_right", "move_up", "move_down"]
const STOCK_META: StringName = &"e1_presentation_stock"
const PROFILE_META: StringName = &"b1_movement_profile"
const MODE_META: StringName = &"p007_control_mode"
const TICK: float = 1.0 / 60.0
## Non-movement King tuning that every profile must leave at P007's values.
const COMBAT_PROPS: Array[String] = [
	"facing_deadzone", "sword_arc_degrees", "sword_reach", "sword_windup", "sword_active",
	"sword_recovery", "dodge_distance", "dodge_duration", "iframe_start", "iframe_end",
	"dodge_cooldown", "dodge_cancel_window", "max_health", "focus_acquire_range", "focus_release_range",
]

var passes: int = 0
var fails: int = 0
var skips: int = 0


func _initialize() -> void:
	create_timer(900.0).timeout.connect(func() -> void:
		print("FAIL  watchdog: test did not finish (script error or stuck scenario)")
		quit(1))
	_run()


func check(cond: bool, msg: String) -> void:
	if cond:
		passes += 1
		print("PASS  ", msg)
	else:
		fails += 1
		print("FAIL  ", msg)


func skip(msg: String) -> void:
	skips += 1
	print("SKIP  ", msg)


func wait(frames: int) -> void:
	for i in frames:
		await physics_frame


## Loads a scene. `pre_ready` (optional) receives the instance before it enters the tree.
func load_scene(path: String, pre_ready: Callable = Callable()) -> void:
	release_all()
	var old_id: int = current_scene.get_instance_id() if current_scene != null else 0
	if pre_ready.is_valid():
		var node: Node = (load(path) as PackedScene).instantiate()
		pre_ready.call(node)
		change_scene_to_node(node)
	else:
		change_scene_to_file(path)
	for i in 60:
		await process_frame
		if current_scene != null and current_scene.get_instance_id() != old_id and current_scene.is_node_ready():
			break
	await physics_frame


func load_b1(profile: int, stock: bool = true, mode_b: bool = false, pre_ready: Callable = Callable()) -> void:
	root.set_meta(PROFILE_META, profile)
	root.set_meta(STOCK_META, stock)
	root.set_meta(MODE_META, "B" if mode_b else "A")
	await load_scene(B1, pre_ready)


func release_all() -> void:
	for action: String in MOVES + ["attack", "dodge", "restart_test", "target_focus"]:
		Input.action_release(action)


func hold_input(v: Vector2) -> void:
	for action: String in MOVES:
		Input.action_release(action)
	if v.x > 0.0: Input.action_press("move_right", v.x)
	if v.x < 0.0: Input.action_press("move_left", -v.x)
	if v.y > 0.0: Input.action_press("move_down", v.y)
	if v.y < 0.0: Input.action_press("move_up", -v.y)


func tap(action: String) -> void:
	Input.action_press(action)
	await physics_frame
	Input.action_release(action)
	await physics_frame


func encounter() -> Node:
	return current_scene.get_node("P007") if current_scene.has_node("P007") else current_scene


func king() -> CombatKing:
	return encounter().get_node("King") as CombatKing


func b1_king() -> RefinementKing:
	return king() as RefinementKing


func enemy() -> Node3D:
	return encounter().get_node("TrainingEnemy") as Node3D


## King at `king_pos`, at rest; enemy frozen (F4 behaviour) at `enemy_pos`.
func place(king_pos: Vector3, enemy_pos: Vector3) -> void:
	hold_input(Vector2.ZERO)
	enemy().set("held", true)
	enemy().global_position = enemy_pos
	king().global_position = king_pos
	king().velocity = Vector3.ZERO
	await wait(2)


func flat_speed(v: Vector3) -> float:
	return Vector2(v.x, v.z).length()


func deg(d: float) -> Vector2:
	return Vector2.from_angle(deg_to_rad(d))


func _run() -> void:
	await test_composition()
	await test_analog_travel()
	await test_profiles()
	await test_profile_retention()
	await test_facing_separation()
	await test_hysteresis()
	await test_focus()
	await test_isolation_and_preservation()
	await test_missing_art()
	await test_walk_phase()
	root.set_meta(PROFILE_META, 0)
	root.set_meta(STOCK_META, true)
	root.set_meta(MODE_META, "A")
	print("\n%d passed, %d failed, %d skipped" % [passes, fails, skips])
	quit(0 if fails == 0 else 1)


# --- 12: scene composition ---

func test_composition() -> void:
	print("-- composition")
	await load_b1(0)
	var k: CombatKing = king()
	check(k.get_script() == RefinementKing and k is CombatKing, "King runs the B1 refinement script, still a P007 CombatKing")
	check(k.opponent == enemy() and enemy().get("king") == k, "opponent reference survives the script override (and the enemy still targets the King)")
	check(k.sword_hit.get_connections().size() >= 1 and k.damaged.get_connections().size() >= 1 and k.focus_changed.get_connections().size() >= 1,
		"P007 encounter signals are connected to the refinement King")
	check(k.health == k.max_health and k.facing_index == 6 and b1_king().display_facing_index == 6, "King starts at full health facing up (compatibility and display)")
	check(is_equal_approx(b1_king().display_hysteresis_degrees, 8.0), "initial display hysteresis tolerance is 8 degrees")
	var ok: bool = true
	var plain_values: Dictionary = {}
	await load_scene(P007)
	for p: String in COMBAT_PROPS:
		plain_values[p] = king().get(p)
	for profile in 3:
		await load_b1(profile)
		for p: String in COMBAT_PROPS:
			ok = ok and king().get(p) == plain_values[p]
	check(ok, "every profile leaves sword, dodge, focus, facing-deadzone and health tuning at P007's values")


# --- 1-3: analog travel ---

func test_analog_travel() -> void:
	print("-- analog travel")
	await load_b1(0)
	for angle: float in [30.0, 60.0, 112.0]:
		await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
		hold_input(deg(angle))
		await wait(8)
		var v: Vector3 = king().velocity
		var got: float = rad_to_deg(Vector2(v.x, v.z).angle())
		check(absf(angle_difference(deg_to_rad(got), deg_to_rad(angle))) < deg_to_rad(1.0) and absf(flat_speed(v) - 5.0) < 0.01,
			"analog input at %.0f deg travels at %.1f deg, %.2f m/s (not snapped)" % [angle, got, flat_speed(v)])
	await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
	hold_input(Vector2(1, 0))
	await wait(8)
	var cardinal: float = flat_speed(king().velocity)
	await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
	hold_input(Vector2(1, 1))
	await wait(8)
	var diagonal: float = flat_speed(king().velocity)
	check(diagonal <= 5.0 + 0.01 and diagonal >= 4.8 and absf(diagonal - cardinal) < 0.01,
		"full keyboard diagonal %.3f m/s is not faster than cardinal %.3f m/s" % [diagonal, cardinal])
	await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
	hold_input(Vector2(0.6, 0))
	await wait(10)
	var partial: float = flat_speed(king().velocity)
	check(absf(partial - 2.5) < 0.05, "0.6 tilt settles at %.3f m/s (radial deadzone 0.2 remapped: 2.5 expected)" % partial)
	await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
	hold_input(Vector2(0.15, 0))
	await wait(10)
	var ground: Vector2 = Vector2(king().global_position.x, king().global_position.z)
	check(flat_speed(king().velocity) < 0.001 and ground.distance_to(Vector2(0, 2)) < 0.001, "input below the deadzone does not move the King")
	hold_input(Vector2.ZERO)


# --- 4: profile timings ---

## Ticks of a velocity ramp: samples strictly between the two end values, plus the final tick.
func ramp_ticks(samples: Array[float], from: float, to: float) -> int:
	var lo: float = minf(from, to)
	var hi: float = maxf(from, to)
	var n: int = 0
	for s: float in samples:
		if s > lo + 0.0001 and s < hi - 0.0001:
			n += 1
	return n + 1


func sample_vx(ticks: int) -> Array[float]:
	var out: Array[float] = []
	for i in ticks:
		await physics_frame
		out.append(king().velocity.x)
	return out


func test_profiles() -> void:
	print("-- movement profiles")
	# Expected per-tick values at 60 Hz with velocity.move_toward(target, rate * delta).
	var expected: Array[Dictionary] = [
		{"name": "Existing", "accel": 4, "stop": 3, "rev": 8, "dist": 0.0667},
		{"name": "Balanced", "accel": 7, "stop": 4, "rev": 14, "dist": 0.1},
		{"name": "Weighted", "accel": 10, "stop": 5, "rev": 20, "dist": 0.1389},
	]
	for i in 3:
		var e: Dictionary = expected[i]
		await load_b1(i)
		var k: CombatKing = king()
		var spec: Dictionary = Refinement.PROFILES[i]
		check(k.move_speed == spec["speed"] and k.acceleration == spec["accel"] and k.deceleration == spec["decel"] and current_scene.get("profile_index") == i,
			"%s profile applied: %.1f m/s, accel %.0f, decel %.0f" % [e["name"], k.move_speed, k.acceleration, k.deceleration])
		await place(Vector3(-4.5, 0, 0), Vector3(5, 0, -5))
		hold_input(Vector2(1, 0))
		var up: Array[float] = await sample_vx(25)
		var accel_ticks: int = ramp_ticks(up, 0.0, 5.0)
		check(absi(accel_ticks - int(e["accel"])) <= 1 and absf(up[-1] - 5.0) < 0.001,
			"%s: rest to full speed in %d ticks (expected %d +/-1)" % [e["name"], accel_ticks, e["accel"]])
		var x0: float = k.global_position.x
		hold_input(Vector2.ZERO)
		var down: Array[float] = await sample_vx(15)
		var stop_ticks: int = ramp_ticks(down, 5.0, 0.0)
		var dist: float = k.global_position.x - x0
		check(absi(stop_ticks - int(e["stop"])) <= 1 and absf(down[-1]) < 0.001,
			"%s: full speed to rest in %d ticks (expected %d +/-1)" % [e["name"], stop_ticks, e["stop"]])
		check(absf(dist - float(e["dist"])) <= 0.03, "%s: stop distance %.3f m (expected %.3f +/-0.03)" % [e["name"], dist, e["dist"]])
		await place(Vector3(-2.0, 0, 0), Vector3(5, 0, -5))
		hold_input(Vector2(1, 0))
		await wait(25)
		hold_input(Vector2(-1, 0))
		var rev: Array[float] = await sample_vx(35)
		var rev_ticks: int = ramp_ticks(rev, 5.0, -5.0)
		check(absi(rev_ticks - int(e["rev"])) <= 1 and absf(rev[-1] + 5.0) < 0.001,
			"%s: full reversal in %d ticks at the acceleration rate (expected %d +/-1; no reversal braking)" % [e["name"], rev_ticks, e["rev"]])
		print("INFO  %s measured: accel %d ticks, stop %d ticks, stop distance %.3f m, reversal %d ticks" % [e["name"], accel_ticks, stop_ticks, dist, rev_ticks])
		hold_input(Vector2.ZERO)


func test_profile_retention() -> void:
	print("-- profile retention")
	await load_b1(0)
	var f9: InputEventKey = InputEventKey.new()
	f9.physical_keycode = KEY_F9
	f9.pressed = true
	var old_id: int = current_scene.get_instance_id()
	Input.parse_input_event(f9)
	var f9_up: InputEventKey = f9.duplicate()
	f9_up.pressed = false
	Input.parse_input_event(f9_up)
	for i in 60:
		await process_frame
		if current_scene != null and current_scene.get_instance_id() != old_id and current_scene.is_node_ready():
			break
	await physics_frame
	check(current_scene.get_instance_id() != old_id and current_scene.get("profile_index") == 1 and king().acceleration == 45.0,
		"F9 restarts the attempt in the next profile (Existing -> Balanced)")
	old_id = current_scene.get_instance_id()
	# P007's Retry listens for the restart_test input event, so send a real event.
	var retry: InputEventAction = InputEventAction.new()
	retry.action = "restart_test"
	retry.pressed = true
	Input.parse_input_event(retry)
	for i in 60:
		await process_frame
		if current_scene != null and current_scene.get_instance_id() != old_id and current_scene.is_node_ready():
			break
	var retry_up: InputEventAction = retry.duplicate()
	retry_up.pressed = false
	Input.parse_input_event(retry_up)
	await physics_frame
	check(current_scene.scene_file_path == B1 and current_scene.get("profile_index") == 1 and king().acceleration == 45.0,
		"Retry reloads the refinement scene and keeps the Balanced profile")
	await load_b1(1, false)
	check(current_scene.get("profile_index") == 1 and not current_scene.get("stock") and king().acceleration == 45.0,
		"presentation switch (placeholder) keeps the Balanced profile")
	await load_b1(2)
	root.set_meta(PROFILE_META, (2 + 1) % 3)
	await load_scene(B1)
	check(current_scene.get("profile_index") == 0 and king().acceleration == 80.0, "F9 wraps Weighted -> Existing")
	root.remove_meta(PROFILE_META)
	await load_scene(B1)
	check(current_scene.get("profile_index") == 0, "with no stored choice the scene starts in Existing")


# --- 5: gameplay vs compatibility vs display facing ---

func test_facing_separation() -> void:
	print("-- facing separation")
	await load_b1(0)
	await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
	hold_input(deg(30.0))
	await wait(3)
	var k: RefinementKing = b1_king()
	var g: float = rad_to_deg(Vector2(k.gameplay_facing.x, k.gameplay_facing.z).angle())
	check(absf(g - 30.0) < 0.5, "gameplay facing follows the exact 30 deg input (%.2f deg)" % g)
	check(k.facing_index == 1 and k.facing_dir.is_equal_approx(CombatKing.direction_for_index(1)), "compatibility facing is still the P007 snap (index 1, 45 deg)")
	check(k.display_facing_index == 1, "display facing: a 30 deg turn from up (60 deg away) switches at once (index 1)")
	hold_input(Vector2(0.3, 0))
	await wait(3)
	check(absf(rad_to_deg(Vector2(k.gameplay_facing.x, k.gameplay_facing.z).angle()) - 30.0) < 0.5 and k.facing_index == 1,
		"input below the facing deadzone keeps both gameplay and compatibility facing")
	hold_input(Vector2.ZERO)
	await wait(2)
	Input.action_press("attack")
	await physics_frame
	Input.action_release("attack")
	await wait(2)
	check(k.attack_dir.is_equal_approx(CombatKing.direction_for_index(1)), "a swing still takes the snapped compatibility direction (45 deg), not the 30 deg gameplay facing")
	await wait(30)
	hold_input(Vector2.ZERO)


# --- 5-6: hysteresis rule ---

## Steers the King through `angles` (one per few ticks) and returns the display index after each.
func sweep(angles: Array, settle: int = 3) -> Array[int]:
	var out: Array[int] = []
	for a: float in angles:
		hold_input(deg(a))
		await wait(settle)
		out.append(b1_king().display_facing_index)
		king().global_position = Vector3(0, 0, 2)
	return out


func test_hysteresis() -> void:
	print("-- display hysteresis")
	var h: Callable = RefinementKing.hysteresis_index
	check(h.call(0, deg(28.0), 8.0) == 0 and h.call(0, deg(30.4), 8.0) == 0 and h.call(0, deg(30.6), 8.0) == 1, "rule: index 0 holds to 30.5 deg (22.5 + 8), then switches")
	check(h.call(0, deg(23.0), 0.0) == 1 and h.call(1, deg(22.0), 0.0) == 0, "tolerance 0 is plain nearest-of-eight")
	check(h.call(7, deg(-10.0), 8.0) == 0 and h.call(0, deg(-31.0), 8.0) == 7 and h.call(0, deg(-29.0), 8.0) == 0, "wraparound 7 <-> 0 handled")
	check(h.call(4, deg(-170.0), 8.0) == 4 and h.call(4, deg(170.0), 8.0) == 4, "wraparound across +/-180 deg keeps index 4")
	var big: bool = true
	for cur in 8:
		for step: int in [1, 2, 3, 4, -1, -2, -3]:
			var target: int = posmod(cur + step, 8)
			for tol: float in [0.0, 5.0, 8.0, 12.0, 20.0]:
				big = big and h.call(cur, Vector2(CombatKing.direction_for_index(target).x, CombatKing.direction_for_index(target).z), tol) == target
	check(big, "every turn of 45 deg or more (all 8 x 7 keyboard directions, tolerance 0-20) switches immediately")
	await load_b1(0)
	await place(Vector3(0, 0, 2), Vector3(5, 0, -5))
	var k: RefinementKing = b1_king()
	var got: Array[int] = await sweep([0.0, 20.0, 28.0])
	var compat_at_28: int = k.facing_index
	check(got == [0, 0, 0] and compat_at_28 == 1, "in play: stick 0 -> 20 -> 28 deg keeps display 0 while compatibility facing is already 1")
	got = await sweep([31.0, 16.0, 14.0])
	check(got == [1, 1, 0], "in play: 31 deg switches to 1; back to 16 keeps 1; 14 returns to 0 (got %s)" % [got])
	got = await sweep([0.0, -28.0, -31.0, -10.0])
	check(got == [0, 0, 7, 0], "in play: wraparound 0 -> 7 -> 0 (got %s)" % [got])
	got = await sweep([0.0, 90.0], 1)
	check(got == [0, 2], "in play: a 90 deg turn switches on the same tick (got %s)" % [got])
	var keyboard_ok: bool = true
	for idx in 8:
		var d: Vector3 = CombatKing.direction_for_index(idx)
		hold_input(Vector2(d.x, d.z))
		await wait(1)
		keyboard_ok = keyboard_ok and k.display_facing_index == idx and k.facing_index == idx
		king().global_position = Vector3(0, 0, 2)
	check(keyboard_ok, "keyboard directions: display and compatibility facing agree on the first tick for all 8")
	hold_input(Vector2.ZERO)


# --- 7: focus ---

func test_focus() -> void:
	print("-- focus")
	await load_b1(0, true, true)
	var k: RefinementKing = b1_king()
	await place(Vector3(0, 0, 2), Vector3(1.5, 0, -2))
	await tap("target_focus")
	await wait(1)
	var to: Vector3 = enemy().global_position - k.global_position
	var bearing: Vector2 = Vector2(to.x, to.z)
	var g: Vector2 = Vector2(k.gameplay_facing.x, k.gameplay_facing.z)
	check(k.focused and k.focus_acquisitions == 1, "Mode B: focus acquires the enemy")
	check(k.facing_index == CombatKing.snap_index(bearing), "focused compatibility facing is P007's snapped bearing (index %d)" % k.facing_index)
	check(absf(rad_to_deg(g.angle_to(bearing))) < 0.5, "focused gameplay facing follows the exact bearing (%.1f deg)" % rad_to_deg(bearing.angle()))
	check(k.display_facing_index == RefinementKing.hysteresis_index(6, bearing.normalized(), 8.0), "focused display facing applies hysteresis to the bearing (index %d)" % k.display_facing_index)
	hold_input(Vector2(0, 1))
	await wait(20)
	hold_input(Vector2.ZERO)
	check(k.focused and k.facing_index == CombatKing.snap_index(Vector2(enemy().global_position.x - k.global_position.x, enemy().global_position.z - k.global_position.z)),
		"focused retreat keeps facing the enemy")
	await place(Vector3(-4, 0, 4), Vector3(4, 0, -4))
	await wait(1)
	check(not k.focused and int(k.focus_releases["range"]) == 1, "focus releases beyond the release range")
	root.set_meta(MODE_META, "A")


# --- 6, 8, 9: gameplay isolation and P007 preservation ---

## Plays one fixed input script and records gameplay state every physics tick.
## Returns [trace lines, display indices, attack directions all snapped].
func trace_run(path: String, mode_b: bool, script: Array, pre_ready: Callable = Callable()) -> Array:
	root.set_meta(MODE_META, "B" if mode_b else "A")
	await load_scene(path, pre_ready)
	# Start every trace at the same simulated time (see tests/e1/e1_presentation_check.gd).
	while float(enemy().get("state_time")) < 0.5 - 0.0001:
		await physics_frame
	var out: Array[String] = []
	var display: Array[int] = []
	var snapped: bool = true
	for step: Array in script:
		hold_input(step[0])
		for i in int(step[1]):
			if step[2] != "" and i % 30 == 0:
				Input.action_press(step[2])
			await physics_frame
			if step[2] != "":
				Input.action_release(step[2])
			var k: CombatKing = king()
			var e: Node3D = enemy()
			out.append("%.4f,%.4f|%d|%d|%s|%d|%d|%.4f,%.4f|%.4f,%.4f|%s|%.4f,%.4f|%d|%d|%.4f" % [
				k.global_position.x, k.global_position.z, k.health, k.attack_phase, k.dodging, k.swings,
				k.facing_index, k.attack_dir.x, k.attack_dir.z, k.dodge_dir.x, k.dodge_dir.z, k.focused,
				e.global_position.x, e.global_position.z, int(e.get("state")), int(e.get("health")), float(e.get("state_time"))])
			if k is RefinementKing:
				display.append((k as RefinementKing).display_facing_index)
			if k.attack_phase != CombatKing.AttackPhase.IDLE:
				snapped = snapped and k.attack_dir.is_equal_approx(CombatKing.direction_for_index(CombatKing.snap_index(Vector2(k.attack_dir.x, k.attack_dir.z))))
	release_all()
	root.set_meta(MODE_META, "A")
	return [out, display, snapped, king().dodges]


## The King is defeated about 5 s in, after which P007 stops all King updates, so the boundary
## approach (28 deg from display 0: display and compatibility facing differ), the swing taken there,
## the partial tilt and the neutral dodge come first. The rest is E1's fixed script.
const SCRIPT_A: Array = [
	[Vector2(1, 0), 10, ""], [Vector2(0.883, 0.469), 20, "attack"], [Vector2(-0.5, 0.3), 30, ""],
	[Vector2.ZERO, 30, ""], [Vector2.ZERO, 1, "dodge"], [Vector2.ZERO, 30, ""],
	[Vector2(-1, 0), 30, ""], [Vector2.ZERO, 1, "attack"], [Vector2(0, -1), 40, ""],
	[Vector2(1, 0), 1, "dodge"], [Vector2.ZERO, 20, ""], [Vector2(0, -0.6), 60, "attack"],
	[Vector2.ZERO, 200, "attack"], [Vector2(1, 1), 30, "dodge"], [Vector2.ZERO, 200, "attack"],
]
const SCRIPT_B: Array = [
	[Vector2.ZERO, 1, "target_focus"], [Vector2(1, 0), 60, "attack"], [Vector2(0, 1), 1, "dodge"],
	[Vector2(0, 1), 40, ""], [Vector2.ZERO, 120, "attack"], [Vector2(-1, 0.2), 60, "attack"],
	[Vector2.ZERO, 1, "dodge"], [Vector2.ZERO, 120, "attack"], [Vector2(0.3, 0.9), 60, "attack"],
]


func first_diff(a: Array, b: Array) -> String:
	for i in mini(a.size(), b.size()):
		if a[i] != b[i]:
			return ", first difference at tick %d: %s vs %s" % [i, a[i], b[i]]
	return "" if a.size() == b.size() else ", lengths %d vs %d" % [a.size(), b.size()]


func set_tolerance(tol: float) -> Callable:
	return func(node: Node) -> void: node.get_node("P007/King").set("display_hysteresis_degrees", tol)


func test_isolation_and_preservation() -> void:
	print("-- isolation and P007 preservation")
	root.set_meta(PROFILE_META, 0)
	root.set_meta(STOCK_META, true)
	var plain_a: Array = await trace_run(P007, false, SCRIPT_A)
	var b1_a: Array = await trace_run(B1, false, SCRIPT_A, set_tolerance(8.0))
	check(plain_a[0] == b1_a[0], "Existing profile, Mode A: gameplay trace identical to plain P007 (%d ticks%s)" % [plain_a[0].size(), first_diff(plain_a[0], b1_a[0])])
	check((plain_a[0] as Array).any(func(s: String) -> bool: return s.split("|")[1] != "3"), "the Mode A script includes enemy hits on the King")
	check(int(plain_a[3]) >= 2, "the Mode A script includes a neutral and a directional dodge (%d dodges)" % plain_a[3])
	check(b1_a[2] and plain_a[2], "every swing direction is one of P007's eight snapped directions")
	var plain_b: Array = await trace_run(P007, true, SCRIPT_B)
	var b1_b: Array = await trace_run(B1, true, SCRIPT_B, set_tolerance(8.0))
	check(plain_b[0] == b1_b[0], "Existing profile, Mode B focused swings and dodges: trace identical to plain P007 (%d ticks%s)" % [plain_b[0].size(), first_diff(plain_b[0], b1_b[0])])
	check((plain_b[0] as Array).any(func(s: String) -> bool: return s.split("|")[8] == "true"), "the Mode B script was actually focused")
	check((plain_b[0] as Array).any(func(s: String) -> bool: return s.split("|")[11] != "3"), "the Mode B script includes a sword hit on the enemy")
	var t0: Array = await trace_run(B1, false, SCRIPT_A, set_tolerance(0.0))
	var t20: Array = await trace_run(B1, false, SCRIPT_A, set_tolerance(20.0))
	check(t0[0] == b1_a[0] and t20[0] == b1_a[0], "hysteresis 0 / 8 / 20 deg: identical gameplay traces%s%s" % [first_diff(t0[0], b1_a[0]), first_diff(t20[0], b1_a[0])])
	check(t0[1] != t20[1], "...while the displayed direction did differ between 0 and 20 deg (the comparison exercised hysteresis)")
	root.set_meta(STOCK_META, false)
	var placeholder: Array = await trace_run(B1, false, SCRIPT_A, set_tolerance(8.0))
	root.set_meta(STOCK_META, true)
	check(placeholder[0] == b1_a[0], "stock vs placeholder presentation: identical gameplay traces%s" % first_diff(placeholder[0], b1_a[0]))


# --- 10: missing restricted art ---

func test_missing_art() -> void:
	print("-- missing King art fallback")
	root.set_meta(PROFILE_META, 0)
	root.set_meta(STOCK_META, true)
	await load_b1(0, true, false, func(node: Node) -> void: node.set("king_asset_root", "res://assets_local/__not_installed__/"))
	var kv: RefinementVisual = king().get_node("B1KingVisual") as RefinementVisual
	await process_frame
	check(kv != null and not kv.active and (king().get_node("Visual") as Node3D).visible, "missing King art: B1 visual inactive, P007 placeholder King visible")
	check((current_scene.get_node("B1HUD/RefinementLabel") as Label).text.contains("King art not found"), "HUD says the King art was not found")
	var plain: Array = await trace_run(P007, false, SCRIPT_A)
	var missing: Array = await trace_run(B1, false, SCRIPT_A, func(node: Node) -> void: node.set("king_asset_root", "res://assets_local/__not_installed__/"))
	check(missing[0] == plain[0], "missing art: the scene runs and its gameplay trace still equals plain P007%s" % first_diff(missing[0], plain[0]))


# --- 11: walk phase ---

func test_walk_phase() -> void:
	print("-- walk phase")
	await load_b1(2)
	var kv: RefinementVisual = king().get_node("B1KingVisual") as RefinementVisual
	if not kv.active:
		skip("walk-phase checks (King art not installed)")
		return
	await place(Vector3(-5, 0, 1), Vector3(5, 0, -5))
	var k: CombatKing = king()
	# Weighted start, then a varying analog tilt, a stop, a resume and a reversal.
	var tilts: Array[float] = []
	for i in 50: tilts.append(1.0)
	for i in 60: tilts.append(0.35 + 0.65 * absf(sin(float(i) * 0.15)))
	for i in 20: tilts.append(0.0)
	for i in 30: tilts.append(0.8)
	for i in 50: tilts.append(-1.0)
	# Continuity: between two samples the phase may move at most the time rendered in between times
	# the full-speed rate. Frames skipped because several rendered frames passed are fine; a jump
	# beyond that bound would mean a speed change rescaled past playback (the E1 defect).
	var violations: int = 0
	var old_violations: int = 0
	var max_step: int = 0
	var backwards_forward: int = 0
	var resume_frames: Array[int] = []
	var samples: int = 0
	var prev_walk: bool = false
	var prev_phase: float = 0.0
	var prev_cycle: float = 0.0
	var prev_old_phase: float = 0.0
	for t: float in tilts:
		hold_input(Vector2(t, 0))
		await physics_frame
		# Several rendered frames per physics tick, as in play; the adapter runs on its own _process.
		for r in 3:
			await process_frame
			var walking: bool = kv.current_clip == "walk"
			# The phase E1's formula would imply at this moment.
			var old_phase: float = kv._cycle_time * kv.walk_fps_at_full_speed * flat_speed(k.velocity) / k.move_speed
			if walking and prev_walk:
				var bound: float = (kv._cycle_time - prev_cycle) * kv.walk_fps_at_full_speed + 0.0001
				if absf(kv.walk_phase - prev_phase) > bound:
					violations += 1
				if absf(old_phase - prev_old_phase) > bound:
					old_violations += 1
				max_step = maxi(max_step, absi(floori(kv.walk_phase) - floori(prev_phase)))
				if kv.walk_phase < prev_phase and k.velocity.x * k.facing_dir.x > 0.0:
					backwards_forward += 1
				samples += 1
			elif walking:
				resume_frames.append(kv.current_frame)
			prev_walk = walking
			prev_phase = kv.walk_phase
			prev_cycle = kv._cycle_time
			prev_old_phase = old_phase
	hold_input(Vector2.ZERO)
	check(samples > 100, "walk was sampled across speed changes (%d samples)" % samples)
	check(violations == 0, "walk phase never jumps beyond its playback rate across speed changes (%d violations)" % violations)
	check(backwards_forward == 0, "forward walking never plays backwards")
	check(resume_frames.size() >= 2 and resume_frames.all(func(f: int) -> bool: return f == 0 or f == 5),
		"every walk start shows the first frame of its playback direction (frames %s)" % [resume_frames])
	print("INFO  largest frame change between samples: %d (several rendered frames can pass between samples)" % max_step)
	print("INFO  E1's elapsed-time formula on the same samples: %d jumps beyond the playback rate" % old_violations)
