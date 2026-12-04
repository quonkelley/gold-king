extends SceneTree
## E1-A2 presentation checks: the read-only visual adapters never change P007 gameplay, the stock
## art shows the frame that matches the actual gameplay phase, the placeholder/stock toggle works,
## and the scene falls back to the P007 placeholders when the local-only King art is absent.
## Mechanical only; never readability, feel, or whether the stock art helps.
##
## Run from the repository root (Godot 4.7.2):
##   <godot> --headless --path . --script res://tests/e1/e1_presentation_check.gd
## Exit code 0 when every check passes, 1 otherwise. King-art checks are skipped (and reported)
## when assets_local/rgs_dev is not installed.

const P007 := "res://game/prototypes/p007_combat_foundation.tscn"
const E1 := "res://game/prototypes/e1/e1_presentation.tscn"
const KingVisual := preload("res://game/prototypes/e1/e1_king_visual.gd")
const BeetleVisual := preload("res://game/prototypes/e1/e1_beetle_visual.gd")
const CombatKing := preload("res://game/prototypes/p007/combat_king.gd")
const TrainingEnemy := preload("res://game/prototypes/p007/training_enemy.gd")
const MOVES: Array[String] = ["move_left", "move_right", "move_up", "move_down"]
const STOCK_META: StringName = &"e1_presentation_stock"

var passes: int = 0
var fails: int = 0
var skips: int = 0


func _initialize() -> void:
	create_timer(600.0).timeout.connect(func() -> void:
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


func load_scene(path: String) -> void:
	release_all()
	var old_id: int = current_scene.get_instance_id() if current_scene != null else 0
	change_scene_to_file(path)
	for i in 60:
		await process_frame
		if current_scene != null and current_scene.get_instance_id() != old_id and current_scene.is_node_ready():
			break
	await physics_frame


func tap(action: String) -> void:
	Input.action_press(action)
	await physics_frame
	Input.action_release(action)
	await physics_frame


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


func encounter() -> Node:
	return current_scene.get_node("P007") if current_scene.has_node("P007") else current_scene


func king() -> CombatKing:
	return encounter().get_node("King") as CombatKing


func enemy() -> TrainingEnemy:
	return encounter().get_node("TrainingEnemy") as TrainingEnemy


func king_visual() -> KingVisual:
	return king().get_node_or_null("E1KingVisual") as KingVisual


func beetle_visual() -> BeetleVisual:
	return enemy().get_node_or_null("E1BeetleVisual") as BeetleVisual


func _run() -> void:
	root.set_meta(STOCK_META, true)
	await test_isolation()
	await test_setup_and_toggle()
	await test_missing_art_fallback()
	await test_king_phase_frames()
	await test_beetle_phase_frames()
	print("\n%d passed, %d failed, %d skipped" % [passes, fails, skips])
	quit(0 if fails == 0 else 1)


## Plays one fixed input script and records the gameplay state every physics tick.
func trace_run(path: String) -> Array[String]:
	await load_scene(path)
	# Loading the King art stalls the first frames, and Godot catches up with extra physics ticks
	# before the trace starts. Start both traces at the same simulated time instead: the enemy's
	# idle timer advances by exactly one fixed physics step per tick, and nothing moves before it ends.
	while enemy().state_time < 0.5 - 0.0001:
		await physics_frame
	var out: Array[String] = []
	var script: Array = [
		[Vector2(-1, 0), 30, ""], [Vector2.ZERO, 1, "attack"], [Vector2(0, -1), 40, ""],
		[Vector2(1, 0), 1, "dodge"], [Vector2.ZERO, 20, ""], [Vector2(0, -0.6), 60, "attack"],
		[Vector2.ZERO, 200, "attack"], [Vector2(1, 1), 30, "dodge"], [Vector2.ZERO, 200, "attack"],
	]
	for step: Array in script:
		hold_input(step[0])
		for i in int(step[1]):
			if step[2] != "" and i % 30 == 0:
				Input.action_press(step[2])
			await physics_frame
			if step[2] != "":
				Input.action_release(step[2])
			var k: CombatKing = king()
			var e: TrainingEnemy = enemy()
			out.append("%.4f,%.4f|%d|%d|%s|%d|%.4f,%.4f|%d|%d|%.4f" % [
				k.global_position.x, k.global_position.z, k.health, k.attack_phase, k.dodging, k.swings,
				e.global_position.x, e.global_position.z, e.state, e.health, e.state_time])
	release_all()
	return out


func test_isolation() -> void:
	var plain: Array[String] = await trace_run(P007)
	root.set_meta(STOCK_META, true)
	var with_visuals: Array[String] = await trace_run(E1)
	check(beetle_visual() != null and beetle_visual().active, "E1 run had the beetle adapter active")
	var first_diff: int = -1
	for i in mini(plain.size(), with_visuals.size()):
		if plain[i] != with_visuals[i]:
			first_diff = i
			break
	check(plain.size() == with_visuals.size() and first_diff == -1,
		"gameplay trace identical with and without the E1 adapters (%d ticks%s)" % [plain.size(),
		"" if first_diff == -1 else ", first difference at tick %d: %s vs %s" % [first_diff, plain[first_diff], with_visuals[first_diff]]])
	var exchanged: bool = plain.any(func(s: String) -> bool: return s.split("|")[1] != "3") and plain.any(func(s: String) -> bool: return s.split("|")[7] != "3")
	check(exchanged, "the traced script includes real hits (health changed), so the comparison covers combat")


func test_setup_and_toggle() -> void:
	root.set_meta(STOCK_META, true)
	await load_scene(E1)
	await process_frame
	var kv: KingVisual = king_visual()
	var bv: BeetleVisual = beetle_visual()
	check(kv != null and bv != null, "E1 scene adds both adapters")
	check(bv.active and not (enemy().get_node("Visual") as Node3D).visible, "stock: beetle shown, enemy placeholder hidden")
	if kv.active:
		check(not (king().get_node("Visual") as Node3D).visible, "stock: King art shown, King placeholder hidden")
	else:
		skip("King art not installed (assets_local/rgs_dev); King placeholder remains")
		check((king().get_node("Visual") as Node3D).visible, "no King art: King placeholder stays visible")
	root.set_meta(STOCK_META, false)
	await load_scene(E1)
	await process_frame
	check((king().get_node("Visual") as Node3D).visible and (enemy().get_node("Visual") as Node3D).visible,
		"placeholder condition: both P007 placeholders visible")
	var stock_shown: bool = (beetle_visual().get_node("StockSprite") as Node3D).visible
	if king_visual().active:
		stock_shown = stock_shown or (king_visual().get_node("StockSprite") as Node3D).visible
	check(not stock_shown, "placeholder condition: no stock sprite visible")
	root.set_meta(STOCK_META, true)


func test_missing_art_fallback() -> void:
	await load_scene(P007)
	var kv: KingVisual = KingVisual.new()
	kv.asset_root = "res://assets_local/__not_installed__/"
	king().add_child(kv)
	await process_frame
	check(not kv.active and (king().get_node("Visual") as Node3D).visible,
		"missing King art: adapter inactive and placeholder visible (no error)")


func test_king_phase_frames() -> void:
	root.set_meta(STOCK_META, true)
	await load_scene(E1)
	var kv: KingVisual = king_visual()
	if not kv.active:
		skip("King frame mapping (King art not installed)")
		return
	enemy().held = true
	enemy().global_position = Vector3(5.0, 0.0, -5.0)
	var phase_ok: bool = true
	var dir_ok: bool = true
	var seen: Dictionary = {}
	Input.action_press("attack")
	await physics_frame
	Input.action_release("attack")
	for i in 40:
		await physics_frame
		# process_frame fires before node _process, so refresh the adapter from the current state
		# (zero delta: it only re-reads gameplay state).
		kv._process(0.0)
		var k: CombatKing = king()
		if k.attack_phase == CombatKing.AttackPhase.IDLE:
			continue
		seen[k.attack_phase] = true
		var f: int = kv.current_frame
		match k.attack_phase:
			CombatKing.AttackPhase.WINDUP: phase_ok = phase_ok and f >= 1 and f <= 3
			CombatKing.AttackPhase.ACTIVE: phase_ok = phase_ok and f >= 4 and f <= 5
			CombatKing.AttackPhase.RECOVERY: phase_ok = phase_ok and f >= 6 and f <= 8
		phase_ok = phase_ok and kv.current_clip == "attack"
		dir_ok = dir_ok and kv.current_dir == CombatKing.snap_index(Vector2(k.attack_dir.x, k.attack_dir.z))
	check(seen.size() == 3, "attack passed through windup, active and recovery")
	check(phase_ok, "King attack frame matches the actual phase (windup 1-3, active 4-5, recovery 6-8)")
	check(dir_ok, "King attack frames use the snapped attack direction")
	await wait(30)
	hold_input(Vector2(0, 1))
	await physics_frame
	Input.action_press("dodge")
	var rolled: bool = false
	var roll_ok: bool = true
	for i in 20:
		await physics_frame
		Input.action_release("dodge")
		kv._process(0.0)
		if king().dodging:
			rolled = true
			roll_ok = roll_ok and kv.current_clip == "roll" and kv.current_dir == 2
	check(rolled and roll_ok, "dodge shows the roll in the dodge direction (down)")
	hold_input(Vector2.ZERO)


func test_beetle_phase_frames() -> void:
	await load_scene(E1)
	var bv: BeetleVisual = beetle_visual()
	var e: TrainingEnemy = enemy()
	king().global_position = Vector3(0.0, 0.0, 0.0)
	e.global_position = Vector3(1.2, 0.0, 0.0)
	var seen: Dictionary = {}
	var ok: bool = true
	for i in 400:
		await physics_frame
		bv._process(0.0)
		var expect_ok: bool = true
		match e.state:
			TrainingEnemy.State.WINDUP:
				expect_ok = bv.current_anim == BeetleVisual.Anim.ATTACK and bv.current_frame == (1 if e.committed else 0)
				seen["windup_committed" if e.committed else "windup_aiming"] = true
			TrainingEnemy.State.STRIKE:
				expect_ok = bv.current_anim == BeetleVisual.Anim.ATTACK and (bv.current_frame == 2 or bv.current_frame == 3)
				seen["strike"] = true
			TrainingEnemy.State.RECOVERY:
				expect_ok = bv.current_anim == BeetleVisual.Anim.ATTACK and (bv.current_frame == 4 or bv.current_frame == 5)
				seen["recovery"] = true
		ok = ok and expect_ok
		if seen.size() == 4:
			break
	check(seen.size() == 4, "beetle passed through aiming, committed, strike and recovery")
	check(ok, "beetle frame matches the actual state (aim 0, committed 1, strike 2-3, recovery 4-5)")
	check(bv.current_dir == BeetleVisual.Dir.LEFT, "beetle striking a King on its left shows the left view")
	e.held = true
	for i in e.max_health:
		e.take_sword_hit()
	await physics_frame
	bv._process(0.0)
	check(bv.current_anim == BeetleVisual.Anim.DEATH, "defeated beetle shows the death clip")
