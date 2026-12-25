extends SceneTree
## Godot 4.7.2 --headless --path . --script res://tests/checkpoint_b/pass01_check.gd
## Drive the derived scene through physics frames. Synthetic controls cannot judge feel.

const Scene := preload("res://game/prototypes/checkpoint_b/pass01.tscn")
const Pass := preload("res://game/prototypes/checkpoint_b/pass01.gd")
const King := preload("res://game/prototypes/checkpoint_b/pass01_king.gd")
const Enemy := preload("res://game/prototypes/p007/training_enemy.gd")
const Sector := preload("res://game/prototypes/p007/combat_sector.gd")
const Encounter := preload("res://game/prototypes/checkpoint_b/pass01_encounter.gd")
const MOVES := ["move_left", "move_right", "move_up", "move_down"]
const HISTORICAL_OPTIONS := {
	"focus_mode": Pass.FocusMode.TOGGLE,
	"roll_playback_speed": 0.8,
	"relative_locomotion": false,
	"active_mobility": 0.7,
	"hit_stop_ticks": 0,
	"contextual_evade": false,
}

var arena: Pass
var k: King
var e: Enemy
var duel: Encounter
var passed: int
var failed: int
var skipped: int


func _initialize() -> void:
	create_timer(180.0).timeout.connect(func() -> void:
		print("FAIL  Pass 01 watchdog")
		quit(1))
	_run()


func check(ok: bool, message: String) -> void:
	if ok:
		passed += 1
		print("PASS  ", message)
	else:
		failed += 1
		print("FAIL  ", message)


func wait(n: int = 1) -> void:
	for i in n:
		await physics_frame


func move(v: Vector2) -> void:
	for action: String in MOVES:
		Input.action_release(action)
	if v.x != 0:
		Input.action_press("move_left" if v.x < 0 else "move_right", absf(v.x))
	if v.y != 0:
		Input.action_press("move_up" if v.y < 0 else "move_down", absf(v.y))


func fresh(options: Dictionary = {}, profile: int = 0, stock: bool = false) -> void:
	await _load_scene(HISTORICAL_OPTIONS.merged(options, true), profile, stock)


func fresh_saved(profile: int = 0, stock: bool = false) -> void:
	await _load_scene({}, profile, stock)


func _load_scene(options: Dictionary, profile: int, stock: bool) -> void:
	move(Vector2.ZERO)
	root.set_meta(Pass.PROFILE_META, profile)
	root.set_meta(Pass.STOCK_META, stock)
	arena = Scene.instantiate() as Pass
	for key: String in options:
		arena.set(key, options[key])
	change_scene_to_node(arena)
	await scene_changed
	duel = arena.get_node("P007") as Encounter
	k = arena.actor
	e = duel.enemy
	e.held = true
	await wait()
	k.global_position = Vector3.ZERO
	e.global_position = Vector3(0, 0, -4)


func stick(v: Vector2) -> void:
	axis(JOY_AXIS_RIGHT_X, v.x)
	axis(JOY_AXIS_RIGHT_Y, v.y)


func axis(which: JoyAxis, value: float) -> void:
	var event := InputEventJoypadMotion.new()
	event.axis = which
	event.axis_value = value
	arena._input(event)


func key(code: Key, echo: bool = false) -> void:
	key_edge(code, true, echo)
	key_edge(code, false)


func key_edge(code: Key, down: bool, echo: bool = false) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.pressed = down
	event.echo = echo
	arena._input(event)


func pad(button: JoyButton) -> void:
	var event := InputEventJoypadButton.new()
	event.button_index = button
	event.pressed = true
	arena._input(event)


func mouse(button: MouseButton) -> void:
	var event := InputEventMouseButton.new()
	event.button_index = button
	event.pressed = true
	arena._input(event)


func _run() -> void:
	check(Engine.physics_ticks_per_second == 60, "60 Hz boundary fixtures")
	await movement()
	await directions()
	await lifecycle()
	await arbitration()
	await evasion()
	await integration()
	await controls()
	await keyboard_combat()
	await focus_modes()
	await roll_comparison()
	await hit_stop()
	await saved_defaults()
	await boundary_cases()
	move(Vector2.ZERO)
	unload_current_scene()
	await process_frame
	await process_frame
	print("=== %d passed, %d failed, %d skipped" % [passed, failed, skipped])
	quit(1 if failed else 0)


func movement() -> void:
	print("-- B1 movement in Pass 01")
	for profile in 3:
		await fresh({}, profile)
		var good: bool = true
		var expected := Vector3.ZERO
		var p: Dictionary = Pass.PROFILES[profile]
		for v: Vector2 in [Vector2.RIGHT, Vector2.LEFT, Vector2.ZERO, Vector2(0.3, 0.4),
				Vector2.from_angle(deg_to_rad(30.0)), Vector2.ONE.normalized()]:
			move(v)
			var sampled := Input.get_vector("move_left", "move_right", "move_up", "move_down")
			for i in 21:
				expected = expected.move_toward(Vector3(sampled.x, 0, sampled.y) * 5.0,
					float(p.decel if v == Vector2.ZERO else p.accel) / 60.0)
				var start: Vector3 = k.global_position
				await wait()
				if good and (expected.distance_to(k.velocity) >= 0.001 or (k.global_position - start).distance_to(expected / 60.0) >= 0.001):
					print("Movement divergence ", sampled, " expected ", expected, " actual ", k.velocity, " step ", k.global_position - start)
				good = good and expected.distance_to(k.velocity) < 0.001
				good = good and (k.global_position - start).distance_to(expected / 60.0) < 0.001
		check(good, "%s acceleration, brake, reversal, partial tilt, diagonals and single travel" % p.name)
	await fresh({"relative_locomotion": true})
	move(Vector2.DOWN)
	key(KEY_Q)
	await wait(6)
	check(is_equal_approx(k.velocity.z, 4.0), "optional backward reduction under focus")
	key(KEY_Q)
	stick(Vector2.UP)
	await wait()
	check(is_equal_approx(k.velocity.z, 4.0), "same reduction under explicit aim")
	move(Vector2.RIGHT)
	await wait(8)
	check(is_equal_approx(k.velocity.x, 5.0), "lateral speed unaffected")


func directions() -> void:
	print("-- B2 selection, aim and input isolation")
	await fresh()
	check(k.opponent == e and e.king == k and k.focus_available and not k.focused,
		"overrides wired, free facing without F2")
	check(k.gameplay_facing.is_equal_approx(Vector3.FORWARD), "neutral starts north")
	key(KEY_E)
	pad(JOY_BUTTON_A)
	key(KEY_SPACE, true)
	move(Vector2.LEFT)
	await wait()
	check(k.swings + k.dodges == 0 and k.gameplay_facing == Vector3.LEFT, "interact and echoes isolated, no automatic aim")
	key(KEY_Q)
	await wait()
	check(k.focused and k.gameplay_facing.z < -0.99, "selection overrides movement")
	stick(Vector2.RIGHT)
	await wait()
	check(k.focus_target == e and k.gameplay_facing == Vector3.RIGHT, "explicit override preserves opponent")
	stick(Vector2(0.15, 0))
	await wait()
	check(k.focused and k.gameplay_facing.z < -0.99, "stick release restores focus")
	key(KEY_Q)
	await wait()
	move(Vector2.ZERO)
	await wait()
	check(not k.focused and k.gameplay_facing == Vector3.LEFT, "release restores movement then last intent")
	var camera: Camera3D = arena.get_node("P007/Camera")
	var pixel: Vector2 = camera.unproject_position(k.global_position + Vector3(1, 0, -1))
	check(arena.cursor_direction(camera, pixel).distance_to(Vector2(1, -1).normalized()) < 0.001,
		"perspective cursor projection on foot plane")
	check(arena.cursor_direction(camera, camera.unproject_position(k.global_position)) == Vector2.ZERO,
		"near-zero cursor ignored")
	await fresh()
	k.global_position.z = 4
	e.global_position.z = -3.01
	key(KEY_Q)
	await wait()
	check(not k.focused, "outside acquisition")
	e.global_position.z = -3
	axis(JOY_AXIS_TRIGGER_LEFT, 0.6)
	pad(JOY_BUTTON_RIGHT_SHOULDER)
	await wait()
	check(k.focused and k.swings == 1 and k._swing_focused, "LT plus RB on inclusive 7 m edge")
	e.global_position.z = -5
	axis(JOY_AXIS_TRIGGER_LEFT, 0.4)
	axis(JOY_AXIS_TRIGGER_LEFT, 0.7)
	await wait()
	check(k.focused and k.focus_acquisitions == 1, "retain at 9 m and ignore trigger chatter")
	e.global_position.z = -5.01
	await wait()
	e.global_position.z = -2
	await wait()
	check(not k.focused and k.focus_releases["range"] == 1, "range invalidation in startup, no reacquisition")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.2)
	axis(JOY_AXIS_TRIGGER_LEFT, 0.7)
	await wait(2)
	check(k.focused and k.attack_phase == King.AttackPhase.ACTIVE, "LT release rearms toggle")
	e.queue_free()
	await process_frame
	await wait(2)
	check(not k.focused and k.sword_hits == 0, "removed target during active is safe")
	await fresh()
	stick(Vector2.from_angle(deg_to_rad(30.0)))
	e.global_position = Vector3(0, 0, 1.2)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(14)
	check(k.attack_dir.distance_to(Vector3(sqrt(0.75), 0, 0.5)) < 0.001 and k.display_facing_index == 1,
		"continuous 30-degree strike with 45-degree sprite")
	check(k.sword_hits == 0 and k.last_contact == "miss", "60-degree offset misses even when snapped bearing would hit")

func lifecycle() -> void:
	print("-- B3 phase boundaries and geometry")
	await fresh()
	e.global_position.z = -1.2
	mouse(MOUSE_BUTTON_LEFT)
	await wait()
	stick(Vector2.RIGHT)
	await wait()
	check(absf(rad_to_deg(k.attack_dir.angle_to(Vector3.FORWARD)) - 30.0) < 0.01, "early total correction limit")
	var locked: Vector3 = k.attack_dir
	await wait()
	stick(Vector2.LEFT)
	await wait()
	check(k.attack_age == 3 and k.attack_dir == locked and e.health == 3, "late startup hold, no damage")
	key(KEY_SHIFT)
	await wait(26)
	check(k.cancels == 1 and e.health == 3 and k.sword_hits == 0 and not k._sword_arc.visible,
		"last startup tick cancellation has no later contact")
	await fresh()
	e.global_position.z = -1.2
	key(KEY_Q)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(5)
	check(k.attack_age == 4 and e.health == 3, "startup through age 4")
	key(KEY_SHIFT)
	await wait()
	check(k.attack_age == 5 and not k.dodging and e.health == 2, "first active tick committed, post-move hit")
	stick(Vector2.DOWN)
	key(KEY_Q)
	await wait(6)
	check(k.attack_age == 11 and not k.focused and k.attack_dir == Vector3.FORWARD
		and k.gameplay_facing == Vector3.BACK and k.sword_hits == 1, "live aim and selection change without bending or double hit")
	await wait()
	check(k.attack_phase == King.AttackPhase.RECOVERY and not k._sword_arc.visible, "recovery begins at 12")
	await wait(4)
	key(KEY_SHIFT)
	await wait()
	check(k.attack_age == 17 and not k.dodging, "no immediate evade on 17")
	await wait()
	check(k.dodging and k.attack_age == 18 and k.cancels == 1, "first late cancel on 18")
	await fresh()
	mouse(MOUSE_BUTTON_LEFT)
	await wait(10)
	e.global_position.z = -1.4
	await wait(3)
	check(k.sword_hits == 1 and e.health == 2, "late entry at reach edge hits once without focus")
	for angle: float in [-55.0, 55.0, -55.1, 55.1, 180.0]:
		var point := Vector3.FORWARD.rotated(Vector3.UP, deg_to_rad(angle)) * 1.2
		check(Sector.contains(Vector3.ZERO, Vector3.FORWARD, 1.4, 110, point) == (absf(angle) <= 55.0),
			"arc contact %.1f degrees" % angle)
	check(Sector.contains(Vector3.ZERO, Vector3.FORWARD, 1.4, 110, Vector3.ZERO)
		and not Sector.contains(Vector3.ZERO, Vector3.FORWARD, 1.4, 110, Vector3.FORWARD * 1.401), "origin and reach miss")
	for factor: float in [0.7, 1.0]:
		await fresh({"active_mobility": factor})
		move(Vector2.RIGHT)
		await wait(5)
		mouse(MOUSE_BUTTON_LEFT)
		await wait(6)
		check(is_equal_approx(k.velocity.x, 5 * factor), "active speed at %.2f" % factor)
		var monotone: bool = true
		for i in 19:
			var speed: float = k.velocity.x
			await wait()
			monotone = monotone and k.velocity.x >= speed - 0.001
		check(monotone and is_equal_approx(k.velocity.x, 5.0) and k.attack_phase == King.AttackPhase.IDLE,
			"smooth return by age 24 at %.2f" % factor)


func arbitration() -> void:
	print("-- one-slot buffering and independent review amendments")
	await fresh()
	key(KEY_SHIFT)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(55)
	check(k.dodges == 1 and k.swings == 0, "ready tie, no delayed attack or held repeat")
	await fresh()
	mouse(MOUSE_BUTTON_LEFT)
	await wait(13)
	move(Vector2.RIGHT)
	key(KEY_SHIFT)
	await wait()
	var deadline: int = k.expiry
	check(k.pending == King.Request.EVADE, "five ticks early is bufferable")
	move(Vector2.ZERO)
	mouse(MOUSE_BUTTON_LEFT)
	await wait()
	check(k.pending == King.Request.EVADE and k.expiry == deadline, "unavailable attack preserves defense and deadline")
	await wait(4)
	check(k.dodging and k.dodge_dir == Vector3.RIGHT and k.pending == King.Request.NONE,
		"buffered direction survives movement release")
	await fresh()
	mouse(MOUSE_BUTTON_LEFT)
	await wait(12)
	key(KEY_SHIFT)
	await wait(7)
	check(not k.dodging and k.pending == King.Request.NONE, "six ticks early cannot execute at expiry")
	await fresh()
	mouse(MOUSE_BUTTON_LEFT)
	await wait(19)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(4)
	stick(Vector2.RIGHT)
	await wait(2)
	check(k.attack_age == 0 and k.swings == 2 and k.attack_dir == Vector3.RIGHT, "buffered attack takes live aim on initiation")
	await fresh()
	key(KEY_SHIFT)
	await wait(12)
	mouse(MOUSE_BUTTON_LEFT)
	key(KEY_SHIFT)
	await wait()
	check(k.swings == 1 and k.evade_age == 12 and k.dodge_cooldown_left > 0, "legal attack beats unavailable re-evade")
	await wait(24)
	key(KEY_SHIFT)
	await wait(5)
	check(k.dodges == 1 and k.pending == King.Request.EVADE, "age 41 still in recovery")
	mouse(MOUSE_BUTTON_LEFT)
	await wait()
	check(k.dodges == 2 and k.swings == 1, "pending evade wins simultaneous eligibility on 42")
	for attack_last in [false, true]:
		await fresh()
		k.dodge_cooldown = 0.4
		key(KEY_SHIFT)
		await wait(12)
		mouse(MOUSE_BUTTON_LEFT)
		await wait(19)
		k._ready_in = 5
		k.press(not attack_last, attack_last, false)
		await wait()
		k.press(attack_last, not attack_last, false)
		await wait()
		check(k.pending == (King.Request.ATTACK if attack_last else King.Request.EVADE), "new legal buffer replaces older in either order")
		arena._reset_input()
		await wait(8)
		check(k.swings == 1 and k.dodges == 1, "window focus loss clears requests")
	await fresh({"contextual_evade": true})
	stick(Vector2.UP)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(13)
	move(Vector2.DOWN)
	key(KEY_SHIFT)
	await wait()
	stick(Vector2.DOWN)
	move(Vector2.UP)
	await wait(5)
	check(k.step_kind == King.Step.BACKSTEP and k.dodge_dir == Vector3.BACK, "buffered contextual classification survives reversal")
	await fresh()
	mouse(MOUSE_BUTTON_LEFT)
	await wait(14)
	key(KEY_SHIFT)
	await wait()
	stick(Vector2.DOWN)
	await wait(4)
	check(k.dodge_dir.is_equal_approx(Vector3.BACK), "buffered neutral fallback captured on request")

func evasion() -> void:
	print("-- B4 travel and protection")
	for age in [2, 3, 9, 10]:
		await fresh()
		key(KEY_SHIFT)
		await wait(age + 1)
		e.global_position = k.global_position + Vector3.FORWARD
		e.strike_dir = Vector3.BACK
		e._resolve_strike(k)
		var protected_now: bool = age in [3, 9]
		check((e.strike_outcome == Enemy.StrikeOutcome.DODGED) == protected_now
			and k.health == (3 if protected_now else 2), "first contact on evade tick %d" % age)
		await wait(12 - age)
		e.global_position = k.global_position + Vector3.FORWARD
		e._resolve_strike(k)
		check(not k.is_invulnerable() and k.health == (3 if protected_now else 2),
			"spent strike cannot hit later")
	await fresh()
	key(KEY_Q)
	pad(JOY_BUTTON_LEFT_SHOULDER)
	await wait(12)
	check(k.dodging and absf(k.global_position.z - 1.75) < 0.01 and k.focused, "neutral moves backward from focus")
	await wait()
	check(k.velocity == Vector3.ZERO and not k.dodging and k.dodge_cooldown_left > 0.0, "stop without overshoot")
	await fresh()
	k.global_position = Vector3(5, 0, 5)
	move(Vector2.ONE.normalized())
	key(KEY_SHIFT)
	await wait(12)
	check(k.global_position.x <= 5.56 and k.global_position.z <= 5.56, "corner blocks both axes")
	await fresh()
	k.global_position.x = 5.3
	move(Vector2.ONE.normalized())
	key(KEY_SHIFT)
	await wait(12)
	check(k.global_position.x < 5.56 and k.global_position.z > 1.0, "slide along wall")
	await fresh()
	e.global_position.z = -1.3
	move(Vector2.UP)
	key(KEY_SHIFT)
	await wait(12)
	check(k.global_position.z > -0.41, "protection does not phase through enemy")
	for row: Array in [
			[Vector2.ZERO, Vector2.UP, King.Step.SPOT, 0.0],
			[Vector2.RIGHT, Vector2.ZERO, King.Step.ROLL, 1.75],
			[Vector2.UP, Vector2.UP, King.Step.ROLL, 1.75],
			[Vector2.DOWN, Vector2.UP, King.Step.BACKSTEP, 1.225],
			[Vector2.RIGHT, Vector2.UP, King.Step.DODGE, 1.75],
			[Vector2.ONE.normalized(), Vector2.UP, King.Step.BACKSTEP, 1.225]]:
		await fresh({"contextual_evade": true})
		move(row[0])
		stick(row[1])
		key(KEY_SHIFT)
		await wait(4)
		var protected_now: bool = k.is_invulnerable()
		move(Vector2.LEFT)
		await wait(8)
		var expected: Vector2 = row[0] * row[3]
		check(k.step_kind == row[2] and Vector2(k.global_position.x, k.global_position.z).distance_to(expected) < 0.01
			and protected_now and k._ready_in == 31, "context %s at %s, same protection and recovery" % [King.Step.keys()[row[2]], row[0]])


func integration() -> void:
	print("-- presentation, mode and integrated outcomes")
	var reference: Array = []
	var shown: Array[int] = []
	for tolerance: float in [0.0, 8.0, 20.0]:
		await fresh({}, 0, tolerance > 0)
		k.display_hysteresis_degrees = tolerance
		move(Vector2.RIGHT)
		await wait(5)
		move(Vector2.from_angle(deg_to_rad(28)))
		await wait(2)
		shown.append(k.display_facing_index)
		var phase: float = arena.king_visual.walk_phase
		await wait(4)
		if tolerance == 8.0:
			if arena.king_visual.active:
				check(arena.king_visual.walk_phase > phase, "stock walk phase advances")
			else:
				skipped += 1
				print("SKIP  local King art absent")
		mouse(MOUSE_BUTTON_LEFT)
		var trace: Array = []
		for i in 25:
			await wait()
			trace.append([k.global_position, k.attack_dir, k.attack_phase, k.sword_hits])
		if reference.is_empty():
			reference = trace
		else:
			check(trace == reference, "art and hysteresis isolated at %.0f degrees" % tolerance)
	check(shown == [1, 0, 0], "exercise actual hysteresis differences")
	await fresh({"king_asset_root": "res://missing_pass01_art/"}, 0, true)
	check(not arena.king_visual.active and k.get_node("Visual").visible, "missing-art fallback")
	duel._debug_label.visible = true
	await process_frame
	await process_frame
	check(duel._coverage.visible and duel._point.visible and duel._coverage.get_parent() == k,
		"diagnostic sector and exact foot point")
	e.global_position.z = -1.1
	e.health = 1
	key(KEY_Q)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(8)
	check(duel.result == "victory" and duel.hits_dealt == 1 and not k.focused and k.finished, "killing blow clears focus and ends encounter")
	key(KEY_SHIFT)
	await wait(3)
	check(k.dodges == 0, "victory prevents new actions")
	var event := InputEventKey.new()
	event.physical_keycode = KEY_R
	event.pressed = true
	duel._unhandled_input(event)
	await scene_changed
	arena = current_scene as Pass
	k = arena.actor
	check(k.health == 3 and not k.focused and k.pending == King.Request.NONE and k.swings == 0, "retry resets attempt")
	await fresh()
	key(KEY_Q)
	await wait()
	e.held = false
	await wait(470)
	check(duel.result == "defeat" and not k.focused and k.health == 0, "live enemy survives wiring and defeats idle King")
	check(InputMap.action_has_event("attack", InputMap.action_get_events("strike")[1])
		and InputMap.action_get_events("target_focus")[1].button_index == JOY_BUTTON_RIGHT_SHOULDER, "legacy actions intact")

func send_key(code: Key) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.pressed = true
	Input.parse_input_event(event)
	Input.flush_buffered_events()
	var release := event.duplicate() as InputEventKey
	release.pressed = false
	Input.parse_input_event(release)
	Input.flush_buffered_events()


func controls() -> void:
	print("-- scene input routing and retained settings")
	await fresh()
	send_key(KEY_F2)
	send_key(KEY_F3)
	send_key(KEY_F4)
	send_key(KEY_Q)
	await wait(2)
	check(k.focused and duel._debug_label.visible and not e.held, "F2 bypass, F3 debug, F4 hold and Q routing")
	send_key(KEY_SHIFT)
	await wait(3)
	check(k.dodging and k.swings == 0, "Shift reaches evade alone through viewport")
	send_key(KEY_F7)
	await scene_changed
	arena = current_scene as Pass
	check(arena.stock and not arena.actor.dodging, "F7 changes art on restart")
	send_key(KEY_F9)
	await scene_changed
	arena = current_scene as Pass
	check(arena.profile_index == 1 and arena.stock and arena.actor.acceleration == 45.0, "F9 profile and art retained")
	send_key(KEY_R)
	await scene_changed
	arena = current_scene as Pass
	check(arena.profile_index == 1 and arena.stock and not arena.actor.focused, "R retains settings and resets focus")
	await fresh()
	key(KEY_SHIFT)
	await wait(10)
	pad(JOY_BUTTON_RIGHT_SHOULDER)
	await wait()
	check(k.pending == King.Request.ATTACK, "RB in last evade ticks is pending")
	arena._on_pad_changed(0, false)
	await wait(5)
	check(k.pending == King.Request.NONE and k.swings == 0, "disconnect clears pending attack")

func keyboard_combat() -> void:
	print("-- Pass 01.1 keyboard and mixed input")
	for binding in [KEY_SPACE, KEY_J]:
		await fresh()
		send_key(binding)
		await wait(27)
		check(k.swings == 1 and k.dodges == 0, "one keyboard swing on %s" % OS.get_keycode_string(binding))
	await fresh()
	send_key(KEY_SPACE)
	send_key(KEY_J)
	mouse(MOUSE_BUTTON_LEFT)
	pad(JOY_BUTTON_RIGHT_SHOULDER)
	await wait(20)
	key(KEY_SPACE, true)
	key(KEY_J, true)
	await wait(8)
	check(k.swings == 1 and k.dodges == 0, "simultaneous attack bindings coalesce and echoes cannot queue")
	send_key(KEY_SHIFT)
	pad(JOY_BUTTON_LEFT_SHOULDER)
	await wait(38)
	key(KEY_SHIFT, true)
	await wait(6)
	check(k.dodges == 1 and k.swings == 1, "Shift and LB coalesce with no held repeat")
	send_key(KEY_SPACE)
	send_key(KEY_SHIFT)
	await wait(14)
	check(k.dodges == 2 and k.swings == 1, "Shift wins a keyboard tie without a later swing")
	# The two backward evades above put the opponent beyond acquisition range.
	await fresh()
	move(Vector2.RIGHT)
	send_key(KEY_Q)
	send_key(KEY_J)
	await wait()
	check(k.focused and k.velocity.x > 0 and k.attack_dir.z < -0.99, "keyboard strafe and focused attack")


func focus_modes() -> void:
	print("-- Pass 01.1 focus gestures")
	await fresh()
	key(KEY_Q)
	await wait()
	check(k.focused and arena.focus_mode == Pass.FocusMode.TOGGLE, "default toggle persists after release")
	key(KEY_Q)
	await wait()
	check(not k.focused, "toggle ends on second press")
	var hold := {"focus_mode": Pass.FocusMode.HOLD}
	await fresh(hold)
	key(KEY_Q)
	await wait()
	check(not k.focused, "short tap cannot leave hold active")
	key_edge(KEY_Q, true)
	await wait(3)
	check(k.focused and k.focus_target == e and k.aim_source == "focus", "Q holds the selected opponent")
	stick(Vector2.RIGHT)
	await wait()
	check(k.focused and k.aim_source == "aim", "manual override retains selection")
	stick(Vector2.ZERO)
	await wait()
	check(k.aim_source == "focus" and k.focus_acquisitions == 1, "held selection resumes without reacquiring")
	stick(Vector2.RIGHT)
	await wait()
	key_edge(KEY_Q, false)
	check(not k.focused, "release clears selection immediately during override")
	stick(Vector2.ZERO)
	await wait()
	check(not k.focused and k.aim_source == "last", "no restoration after release")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.54)
	await wait()
	check(not k.focused, "partial trigger below engagement")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.55)
	await wait()
	for value: float in [0.51, 0.36, 0.56, 0.41]:
		axis(JOY_AXIS_TRIGGER_LEFT, value)
		await wait()
	check(k.focused and k.focus_acquisitions == 2, "trigger hysteresis maintains one acquisition")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.35)
	check(not k.focused, "trigger release at lower boundary")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.8)
	pad(JOY_BUTTON_LEFT_SHOULDER)
	await wait()
	check(k.focused and k.dodging and k.dodge_dir.is_equal_approx(Vector3.BACK), "LT and LB on the same tick")
	key_edge(KEY_Q, true)
	axis(JOY_AXIS_TRIGGER_LEFT, 0.0)
	await wait()
	check(k.focused, "overlapping holds retain selection until last release")
	key_edge(KEY_Q, false)
	check(not k.focused and k.dodging, "release during evade preserves committed travel")
	await fresh(hold)
	k.global_position.z = 4
	e.global_position.z = -4
	key_edge(KEY_Q, true)
	await wait()
	e.global_position.z = -2
	key_edge(KEY_Q, true, true)
	await wait(3)
	check(not k.focused, "failed acquisition stays clear when target enters range")
	key_edge(KEY_Q, false)
	axis(JOY_AXIS_TRIGGER_LEFT, 0.9)
	await wait()
	e.global_position.z = -5.1
	await wait()
	e.global_position.z = -2
	axis(JOY_AXIS_TRIGGER_LEFT, 0.7)
	await wait(2)
	check(not k.focused and k.focus_acquisitions == 1, "invalidated held trigger cannot reacquire")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.2)
	axis(JOY_AXIS_TRIGGER_LEFT, 0.8)
	await wait()
	check(k.focused and k.focus_acquisitions == 2, "fresh trigger press reacquires")
	arena._on_pad_changed(0, false)
	check(not k.focused, "disconnect releases held focus")
	key_edge(KEY_Q, true)
	await wait()
	arena._reset_input()
	check(not k.focused, "window focus loss releases Q")
	await fresh(hold)
	key_edge(KEY_Q, true)
	await wait()
	e.queue_free()
	await process_frame
	await wait(2)
	check(not k.focused and k.focus_target == null, "removed target invalidates held selection")


func roll_comparison() -> void:
	print("-- visual roll comparison")
	var reference: Array = []
	for speed: float in [1.0, 0.8]:
		await fresh({"roll_playback_speed": speed}, 0, true)
		var visual := arena.king_visual
		key(KEY_SHIFT)
		var trace: Array = []
		for age in 43:
			await wait()
			trace.append([k.global_position, k.velocity, k.dodging, k.is_invulnerable(), k._ready_in])
			if visual.active and age in [6, 12, 15]:
				visual._update_visual(0.0)
				if age == 6:
					check(visual.current_clip == "roll" and visual.current_frame == (6 if speed == 1.0 else 5),
						"mid-roll frame at %.1fx" % speed)
				elif age == 12:
					check(visual.current_clip == ("idle" if speed == 1.0 else "roll") and not k.dodging,
						"only slow roll finishes at rest after travel")
				else:
					check(visual.current_clip == "idle", "roll complete at 250 ms")
		if not visual.active:
			skipped += 1
			print("SKIP  local roll frames at ", speed)
		if reference.is_empty():
			reference = trace
		else:
			check(trace == reference, "same travel, velocity, protection and cooldown at both roll rates")
	for attack in [true, false]:
		await fresh({"roll_playback_speed": 0.8, "contextual_evade": true}, 0, true)
		move(Vector2.RIGHT)
		key(KEY_SHIFT)
		await wait(10)
		move(Vector2.ZERO)
		if attack:
			key(KEY_SPACE)
		await wait(2)
		if not attack:
			move(Vector2.LEFT)
		await wait()
		check(k.step_kind == King.Step.ROLL and not k.dodging and (k.swings == 1 if attack else k.velocity.x < 0),
			"attack or movement available on travel exit")
		if arena.king_visual.active:
			arena.king_visual._update_visual(0.0)
			check(arena.king_visual.current_clip == ("attack" if attack else "walk"),
				"first available action interrupts remaining rotation")


func hit_stop() -> void:
	print("-- bounded local hit-stop")
	await fresh({"hit_stop_ticks": 2}, 0, true)
	e.held = false
	e.global_position.z = -1.25
	mouse(MOUSE_BUTTON_LEFT)
	await wait(6)
	var enemy_time: float = e.state_time
	var encounter_time: float = duel.elapsed
	var tick: int = k.input_tick
	var pos: Vector3 = k.global_position
	check(k.attack_age == 5 and e.health == 2 and arena.stopped_ticks == 0, "contact completes before freeze")
	key(KEY_SHIFT)
	key(KEY_Q)
	move(Vector2.LEFT)
	await wait(2)
	check(k.input_tick == tick + 2 and k.attack_age == 5 and e.state_time == enemy_time
		and duel.elapsed == encounter_time and k.global_position == pos and arena.stopped_ticks == 2,
		"two ticks hold both actors and encounter time, input clock advances")
	check(k.pending == King.Request.NONE and not k.focused, "too-early evade discarded, toggle deferred")
	await wait()
	check(k.focused and k.attack_age == 6 and e.state_time > enemy_time and duel.elapsed > encounter_time
		and k.global_position != pos and arena.king_visual.is_processing(), "all resume and focus applies once")
	await wait(21)
	check(k.dodges == 0 and k.sword_hits == 1 and arena.stopped_ticks == 2, "no replayed contact or stale evade")
	await fresh({"hit_stop_ticks": 2})
	mouse(MOUSE_BUTTON_LEFT)
	await wait(25)
	check(arena.stopped_ticks == 0, "miss does not freeze")
	e.global_position.z = -1.2
	mouse(MOUSE_BUTTON_LEFT)
	await wait(2)
	key(KEY_SHIFT)
	await wait(20)
	check(arena.stopped_ticks == 0 and k.sword_hits == 0, "cancel does not freeze")
	await fresh({"hit_stop_ticks": 2})
	e.global_position.z = -1.2
	e.health = 1
	mouse(MOUSE_BUTTON_LEFT)
	await wait(9)
	check(arena.stopped_ticks == 0 and k.finished, "terminal hit skips freeze")
	await fresh({"hit_stop_ticks": 2})
	e.global_position.z = -1.2
	mouse(MOUSE_BUTTON_LEFT)
	await wait(5)
	e.held = false
	e.state = Enemy.State.STRIKE
	e.state_time = 0.0
	e.strike_dir = Vector3.BACK
	await wait()
	check(k.health == 2 and e.health == 2, "same-tick incoming strike unaffected")
	e.held = true
	await wait(3)
	check(e.held and arena.stopped_ticks == 2, "F4 hold survives local freeze")
	await fresh({"hit_stop_ticks": 2})
	e.global_position.z = -1.2
	mouse(MOUSE_BUTTON_LEFT)
	await wait(7)
	send_key(KEY_F4)
	await wait(2)
	check(not e.held and e.state_time > 0.0, "F4 release during stop applies on resume")
	await fresh({"hit_stop_ticks": 2})
	e.global_position.z = -1.2
	mouse(MOUSE_BUTTON_LEFT)
	await wait(7)
	send_key(KEY_R)
	await scene_changed
	arena = current_scene as Pass
	await wait(2)
	check(arena.stopped_ticks == 0 and arena.actor.freeze_remaining == 0
		and arena.actor.health == 3, "retry during freeze starts clean")


func saved_defaults() -> void:
	print("-- committed Pass 01.1 saved scene defaults")
	await fresh_saved(0, true)
	check(arena.focus_mode == Pass.FocusMode.HOLD
		and is_equal_approx(arena.roll_playback_speed, 1.0)
		and arena.hit_stop_ticks == 2
		and not arena.relative_locomotion
		and is_equal_approx(arena.active_mobility, 0.7)
		and not arena.contextual_evade,
		"saved scene loads committed Hold, 1.00x roll, 2-tick stop and baseline flags")
	key(KEY_Q)
	await wait()
	check(not k.focused, "saved Hold ignores short Q tap")
	key_edge(KEY_Q, true)
	await wait(2)
	check(k.focused and k.focus_target == e and k.aim_source == "focus",
		"saved Hold acquires while Q is held")
	stick(Vector2.RIGHT)
	await wait()
	check(k.focused and k.aim_source == "aim", "saved Hold preserves target during manual override")
	stick(Vector2.ZERO)
	await wait()
	check(k.focused and k.aim_source == "focus" and k.focus_acquisitions == 1,
		"saved Hold resumes focus after manual override")
	key_edge(KEY_Q, false)
	await wait()
	check(not k.focused and k.focus_target == null, "saved Hold releases focus on Q release")
	await fresh_saved(0, true)
	var visual := arena.king_visual as Pass.PassVisual
	check(is_equal_approx(visual.roll_speed, 1.0), "saved visual adapter receives 1.00x roll speed")
	key(KEY_SHIFT)
	var mid_frame: int = -1
	var exit_clip: String = ""
	for age in 13:
		await wait()
		if visual.active and age == 6:
			visual._update_visual(0.0)
			mid_frame = visual.current_frame
		elif visual.active and age == 12:
			visual._update_visual(0.0)
			exit_clip = visual.current_clip
	check(not k.dodging and absf(k.global_position.z - 1.75) < 0.01 and k.dodge_cooldown_left > 0.0,
		"saved roll completes 1.75 m travel in 12 ticks")
	if visual.active:
		check(mid_frame == 6 and exit_clip == "idle",
			"saved 1.00x roll plays mid-frame 6 and finishes cleanly on travel exit")
	else:
		skipped += 1
		print("SKIP  saved 1.00x roll frames (local King art absent)")
	await fresh_saved(0, true)
	e.held = false
	e.global_position.z = -1.25
	mouse(MOUSE_BUTTON_LEFT)
	await wait(6)
	var enemy_time: float = e.state_time
	var encounter_time: float = duel.elapsed
	var tick: int = k.input_tick
	var pos: Vector3 = k.global_position
	check(k.attack_age == 5 and e.health == 2 and arena.stopped_ticks == 0,
		"saved scene completes sword contact before hit-stop")
	move(Vector2.LEFT)
	await wait(2)
	check(arena.stopped_ticks == 2 and k.attack_age == 5 and e.state_time == enemy_time
		and duel.elapsed == encounter_time and k.global_position == pos and k.input_tick == tick + 2,
		"saved 2-tick hit-stop holds actors and encounter time while input clock advances")
	await wait()
	check(k.attack_age == 6 and e.state_time > enemy_time and duel.elapsed > encounter_time
		and k.global_position != pos,
		"saved scene resumes motion and timers after 2-tick hit-stop")
	move(Vector2.ZERO)
	send_key(KEY_R)
	await scene_changed
	arena = current_scene as Pass
	await wait()
	check(arena.focus_mode == Pass.FocusMode.HOLD
		and is_equal_approx(arena.roll_playback_speed, 1.0)
		and arena.hit_stop_ticks == 2
		and arena.stopped_ticks == 0,
		"retry reloads committed saved defaults cleanly")

func boundary_cases() -> void:
	print("-- additional live and buffered boundary cases")
	await fresh()
	key(KEY_Q)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(11)
	key(KEY_SHIFT)
	e.global_position.z = -1.1
	await wait()
	check(k.attack_age == 11 and k.sword_hits == 1 and not k.dodging, "last active tick still hits under evade press")
	check(k.pending == King.Request.NONE, "outside defensive buffer at last active tick")
	await fresh()
	key(KEY_Q)
	key(KEY_SHIFT)
	await wait(3)
	var heading: Vector3 = k.dodge_dir
	e.queue_free()
	await process_frame
	await wait(2)
	check(not k.focused and k.dodge_dir == heading and k.dodging, "removal cannot redirect active evade")
	await fresh()
	move(Vector2.UP)
	stick(Vector2.RIGHT)
	await wait(3)
	key(KEY_SHIFT)
	await wait()
	check(k.dodge_dir == Vector3.FORWARD, "movement wins over perpendicular aim")
	await fresh()
	move(Vector2.ONE.normalized())
	mouse(MOUSE_BUTTON_LEFT)
	await wait(13)
	key(KEY_SHIFT)
	mouse(MOUSE_BUTTON_LEFT)
	await wait()
	check(k.pending == King.Request.EVADE, "simultaneous blocked requests retain bufferable defense")
	var deadline: int = k.expiry
	k._ready_in = 20
	await wait(6)
	check(k.input_tick == deadline and k.pending == King.Request.NONE and k.dodges == 0,
		"pending request expires before arbitration if readiness slips")
	await fresh()
	key(KEY_SHIFT)
	await wait(11)
	mouse(MOUSE_BUTTON_LEFT)
	await wait(2)
	check(k.swings == 1 and k.attack_age == 0 and not k.dodging, "buffered attack starts on evade travel exit")
	key(KEY_SHIFT)
	await wait()
	check(k.cancels == 0 and k.attack_phase == King.AttackPhase.WINDUP, "unavailable evade cannot cancel startup")
	await fresh({"hit_stop_ticks": 2, "active_mobility": 1.0, "contextual_evade": true, "relative_locomotion": true}, 0, true)
	check(k.relative_travel and k.contextual and k.active_scale == 1.0 and arena.hit_stop_ticks == 2, "independent options compose")
	var visual := arena.king_visual
	if visual.active:
		stick(Vector2.UP)
		mouse(MOUSE_BUTTON_LEFT)
		await wait(2)
		await process_frame
		await process_frame
		check(visual.current_clip == "attack" and visual.current_frame in [1, 2, 3], "preparation frames")
		await wait(5)
		await process_frame
		await process_frame
		check(visual.current_clip == "attack" and visual.current_frame in [4, 5], "active frames")
		await wait(7)
		await process_frame
		await process_frame
		check(visual.current_clip == "attack" and visual.current_frame in [6, 7, 8], "recovery frames")
		await wait(12)
		key(KEY_SHIFT)
		await wait(3)
		await process_frame
		await process_frame
		check(visual.current_clip == "idle" and k.step_kind == King.Step.SPOT, "spot avoids traveling roll clip")
	else:
		skipped += 1
		print("SKIP  local King action frames")
	# Load the historical fixture after new controls and any recent hit audio.
	move(Vector2.ZERO)
	root.set_meta(Pass.PROFILE_META, 0)
	change_scene_to_file("res://game/prototypes/checkpoint_b/combat_refinement.tscn")
	await scene_changed
	await wait(35)
	var original := current_scene.get_node("P007/King") as Pass.RefinementKing
	check(original.get_script() == Pass.RefinementKing and not original.focus_available, "B1 reopens with original King and F2 mode")
