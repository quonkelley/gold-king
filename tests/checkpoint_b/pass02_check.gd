extends "res://tests/checkpoint_b/pass01_check.gd"
## Reuse only the SceneTree driver and event helpers. Run Pass 01 separately.
const Candidate := preload("res://game/prototypes/checkpoint_b/pass02.tscn")
const Trial := preload("res://game/prototypes/checkpoint_b/pass02.gd")
const Beetle := preload("res://game/prototypes/checkpoint_b/pass02_enemy.gd")
const Visual := preload("res://game/prototypes/checkpoint_b/pass02_king_visual.gd")

var trial: Trial
var bug: Beetle


func _initialize() -> void:
	create_timer(240.0).timeout.connect(func() -> void:
		print("FAIL  Pass 02 watchdog")
		quit(1))
	_run()


func _run() -> void:
	check(Engine.physics_ticks_per_second == 60, "60 Hz")
	await launch()
	await feedback()
	await boundaries()
	await pressure()
	await forward_step()
	await step_obstruction()
	await step_timing()
	await repeated_presses()
	for stop in [0, 3, 4, 5]:
		await pause_checks(stop)
		for evade: bool in [true, false]:
			await requests(stop, evade)
	await rolls()
	await live_boundaries()
	await live_duels()
	await fresh()
	check(arena.get_script() == Pass and arena.actor.get_script() == King and e.get_script() == Enemy,
		"re-enter original Pass 01.1 without Pass 02 extensions")
	move(Vector2.ZERO)
	unload_current_scene()
	await process_frame
	await process_frame
	print("=== %d passed, %d failed, %d skipped" % [passed, failed, skipped])
	quit(1 if failed else 0)


func start(options: Dictionary = {}, distance: float = 1.25, scene: PackedScene = Candidate) -> void:
	move(Vector2.ZERO)
	var next := scene.instantiate() as Trial
	restore_legacy_enemy(next)
	for option: String in options:
		next.set(option, options[option])
	change_scene_to_node(next)
	await scene_changed
	await bind_scene(distance)


func bind_scene(distance: float) -> void:
	trial = current_scene as Trial
	arena = trial
	duel = trial.duel
	bug = trial.duel.beetle
	k = trial.actor
	e = bug
	if distance < 0.0:
		await wait()
		return
	e.held = true
	await wait()
	k.global_position = Vector3.ZERO
	e.global_position = Vector3.FORWARD * distance


# Only the original 02.1 assertions below use this in-memory opponent.
# Set fields before _ready so starting health and both displays agree.
func restore_legacy_enemy(next: Trial) -> void:
	var old := next.get_node("P007/TrainingEnemy") as Beetle
	old.max_health = 3
	old.damage = 1
	old.start_delay = 1.0
	old.move_speed = 3.0
	old.attack_trigger_range = 1.5
	old.windup = 0.5
	old.commit_time = 0.25
	old.recovery = 0.6
	old.interrupted_recovery_ticks = 12


func start_live(distance: float = -1.0) -> void:
	move(Vector2.ZERO)
	change_scene_to_packed(Candidate)
	await scene_changed
	await bind_scene(distance)


func live_boundaries() -> void:
	await start_live()
	check(pinned() and trial.presentation == Trial.Presentation.QUIET and bug.coordinated
		and bug.early_interrupt and trial.focus_mode == Pass.FocusMode.HOLD and trial.hit_stop_ticks == 0
		and trial.roll_timing == Visual.Timing.SLOW_CENTER and k.health == 3 and k.sword_reach == 1.4
		and k.ground_distance_to(e) == 6.0, "02.2 saved player, presentation and spawn")
	check(e.health == 5 and e.max_health == 5 and e.damage == 2 and e.start_delay == 0.45
		and e.move_speed == 4.5 and e.attack_trigger_range == 1.65 and e.windup == 0.4
		and e.commit_time == 0.2 and e.strike_time == 0.15 and e.recovery == 0.3
		and bug.interrupted_recovery_ticks == 6 and e.strike_reach == 1.8 and e.strike_arc_degrees == 90.0,
		"02.2 live enemy overrides")
	await wait(26)
	check(e.state == Enemy.State.IDLE and k.ground_distance_to(e) == 6.0, "no approach in first 26 ticks")
	await wait()
	check(e.state == Enemy.State.APPROACH, "approach on 27th tick")
	await wait(59)
	check(e.state == Enemy.State.WINDUP and e.state_time == 0 and k.health == 3,
		"untouched spawn reaches W0 at tick 85")
	await wait(23)
	check(k.health == 3 and e.committed, "untouched player safe through tick 108")
	await wait()
	check(k.health == 1 and e.hits_landed == 1, "first idle hit on tick 109")

	await start_live(1.25)
	await windup()
	await swing_at(6)
	check(bug.interrupted and bug.resistant and not e._telegraph.visible and e.health == 4
		and trial.effects.impacts == 1 and trial.effects.sparks == 1, "W11 cancels with one impact")
	await wait(5)
	check(bug.interrupted and e.state == Enemy.State.RECOVERY, "short recovery through +5")
	await wait()
	check(not bug.interrupted and e.state == Enemy.State.APPROACH, "short recovery ends +6")
	await wait()
	check(bug.protected_tracking() and not bug._preview.visible, "protected windup +7")
	await wait(11)
	key(KEY_SPACE)
	await wait(6)
	check(e.health == 3 and bug.interruptions == 1 and bug.resistant and e.committed,
		"repeat swing at +24 cannot disarm the protected attack")
	await wait(6)
	check(bug.resistant and e.hits_landed == 0, "resists until strike entry")
	await wait()
	check(not bug.resistant and e.state == Enemy.State.STRIKE and k.health == 1, "retaliation at +31")

	await start_live(1.25)
	await windup()
	await swing_at(7)
	var lock: Vector3 = e.strike_dir
	var origin: Vector3 = e.global_position
	check(e.committed and bug.interruptions == 0 and bug._preview.is_visible_in_tree()
		and e._telegraph.global_basis.x.is_equal_approx(lock) and trial.bug_visual.current_anim == trial.bug_visual.Anim.ATTACK,
		"W12 contact locks direction and shows preview")
	k.global_position.x += 0.2
	await wait(11)
	check(e.global_position == origin and k.health == 3 and bug._preview.visible, "W23 remains a warning")
	var aligned: bool = true
	for age in 9:
		await wait()
		var target: Vector3 = origin + lock * (0.05 * mini(age + 1, 6))
		aligned = aligned and e.state == Enemy.State.STRIKE and e.strike_dir == lock \
			and e.global_position.is_equal_approx(target) and not bug._preview.visible \
			and e._telegraph.is_visible_in_tree() and e._telegraph.global_basis.x.is_equal_approx(lock) \
			and e._telegraph.global_position.is_equal_approx(target + Vector3.UP * 0.03)
	check(aligned and k.health == 1 and e.hits_landed == 1 and duel._health_label.text.count("♥") == 1,
		"W24–32 live step, one two-heart impact and aligned cue")
	await wait()
	check(e.state == Enemy.State.RECOVERY and not e._telegraph.visible, "W33 opens punish")
	await wait(17)
	check(e.state == Enemy.State.RECOVERY, "W50 still open")
	await wait()
	check(e.state == Enemy.State.APPROACH, "W51 ends 18-tick recovery")

	await start_live(0.98)
	await windup()
	await wait(23)
	var player: Vector3 = k.global_position
	await wait(2)
	check(bug._blocked and e.global_position.z <= -0.899 and k.global_position == player
		and k.health == 1, "live step stops against the King without pushing")
	send_key(KEY_R)
	await scene_changed
	await bind_scene(-1.0)
	check(k.health == 3 and e.health == 5 and e.damage == 2 and not bug._blocked and not bug.resistant
		and not bug._preview.visible and e.state == Enemy.State.IDLE and k.ground_distance_to(e) == 6.0,
		"retry restores live duel after collision")
	await start_live(1.25)
	e.health = 1
	await windup()
	origin = e.global_position
	await swing_at(19)
	check(duel.result == "victory" and e.state == Enemy.State.DEFEATED and k.health == 3
		and e.global_position == origin and not e._telegraph.visible, "lethal W24 wins before movement or damage")
	await start_live(1.25)
	await windup()
	await wait(16)
	move(Vector2.DOWN)
	await wait(7)
	move(Vector2.ZERO)
	await wait(10)
	check(k.health == 1 and e.hits_landed == 1, "late walking retreat caught by live step")


# Zero-based ticks from the first controllable frame. Only send player input
# after loading the saved scene. These scripts probe timing, not win rates.
func live_duels() -> void:
	for route: String in ["stand", "rush", "late", "roll", "walk"]:
		if route in ["stand", "late"]:
			await start_live(1.25 if route == "stand" else 1.48)
			e._enter(Enemy.State.APPROACH)
			e.held = false
		else:
			await start_live()
			move(Vector2.UP)
		if route in ["roll", "walk"]:
			key_edge(KEY_Q, true)
		var hits: Array[int] = []
		var damage: Array[int] = []
		var counters: Array[int] = []
		for t in 310:
			match route:
				"stand", "late":
					if route == "late" and t in [9, 12]:
						move(Vector2.UP if t == 9 else Vector2.ZERO)
					if t % 4 == 0:
						send_key(KEY_SPACE)
				"rush":
					if t >= 4 and (t - 4) % 7 == 0:
						send_key(KEY_SPACE)
				"roll":
					if t in [42, 85, 109, 152, 176]:
						send_key(KEY_SPACE)
					if t in [72, 139]:
						send_key(KEY_SHIFT)
				"walk":
					if t >= 41:
						match (t - 41) % 52:
							0, 22, 51: move(Vector2.ZERO)
							3: move(Vector2.DOWN)
							30: move(Vector2.UP)
							41: send_key(KEY_SPACE)
			var recovering: bool = e.state == Enemy.State.RECOVERY and not bug.interrupted
			await wait()
			if k.sword_hits > hits.size():
				hits.append(t)
				if recovering:
					counters.append(t)
			if e.hits_landed > damage.size():
				damage.append(t)
			if not duel.result.is_empty():
				break
		move(Vector2.ZERO)
		key_edge(KEY_Q, false)
		print("LIVE ", route, " contacts ", hits, " taken ", damage, " recovery ", counters)
		check(duel._health_label.text.count("♥") == k.health and duel._health_label.text.count("●") == e.health
			and duel.hits_taken == damage.size() and trial.effects.impacts == hits.size(), "HUD and contacts " + route)
		match route:
			"stand":
				check(duel.result == "defeat" and damage == [36, 88] and hits == [5, 29, 53, 77]
					and e.health == 1 and k.health == 0, "two ignored strikes beat close pressure")
			"rush":
				check(duel.result == "defeat" and damage == [69, 138] and e.health == 1,
					"former clean rush loses at spawn")
			"late":
				check(duel.result == "victory" and k.health == 1 and damage == [42]
					and bug.interruptions == 2 and hits == [11, 29, 53, 77, 101],
					"late entry survives at one heart after protected retaliation")
			"roll":
				check(duel.result == "victory" and k.health == 3 and e.dodges_confirmed == 2
					and bug.interruptions == 2 and counters == [90, 157] and hits == [47, 90, 114, 157, 181],
					"early interruption, two protected dodges and recovery counters")
			"walk":
				check(duel.result == "victory" and k.health == 3 and k.dodges == 0 and e.attacks_completed == 5
					and counters == [90, 139, 191, 243, 295], "five walking escapes into clean recovery punishes")


func pinned() -> bool:
	return trial.profile_index == 0 and k.move_speed == 5.0 and k.acceleration == 80.0 \
		and k.deceleration == 120.0 and not k.contextual and not k.relative_travel \
		and is_equal_approx(k.active_scale, 0.7) and k.ticks(k.buffer_seconds) == 6


func launch() -> void:
	root.set_meta(Pass.PROFILE_META, 2)
	root.set_meta(Pass.STOCK_META, false)
	await start()
	check(pinned() and trial.stock and trial.focus_mode == Pass.FocusMode.HOLD and trial.hit_stop_ticks == 0
		and trial.presentation == Trial.Presentation.QUIET and trial.roll_timing == Visual.Timing.SLOW_CENTER
		and bug.early_interrupt and bug.coordinated, "02.1 saved Quiet candidate with Slow Center")
	# Preserve the original comparison alongside the new saved default.
	await start({"roll_timing": Visual.Timing.REDISTRIBUTED})
	check(pinned() and trial.stock and trial.focus_mode == Pass.FocusMode.HOLD and trial.hit_stop_ticks == 0
		and trial.roll_timing == Visual.Timing.REDISTRIBUTED and bug.early_interrupt and bug.coordinated,
		"Quiet candidate pins Existing despite saved F9 and F7 state")
	check(k.max_health == 3 and e.max_health == 3 and k.sword_reach == 1.4 and e.attack_trigger_range == 1.5
		and e.damage == 1 and e.strike_reach == 1.8 and e.strike_arc_degrees == 90.0, "duel numbers")
	key_edge(KEY_Q, true)
	await wait()
	stick(Vector2.RIGHT)
	await wait()
	check(k.focused and k.aim_source == "aim" and duel._focus_ring.visible, "manual override retains selection")
	stick(Vector2.ZERO)
	await wait()
	check(k.aim_source == "focus", "release returns to Hold focus")
	key_edge(KEY_Q, false)
	e.held = false
	for code: Key in [KEY_F3, KEY_F4, KEY_F7, KEY_F9]:
		send_key(code)
	await wait(2)
	check(current_scene == trial and pinned() and not e.held and not k.focused and not trial._label.visible
		and not duel._mode_label.visible and not duel._debug_label.visible and not duel._coverage.visible
		and not duel._point.visible and not duel.get_node("HUD/ControlsLabel").visible
		and not k.get_node("FootMarker").visible and not e.get_node("FootMarker").visible
		and duel._health_label.visible, "Quiet hides diagnostics and blocks developer keys")
	check(k.sword_hit.get_connections().size() == 1 and e.hit_taken.get_connections().size() == 2
		and trial.duel.confirmed.get_connections().size() == 1
		and k.get_children().filter(func(n: Node) -> bool: return n is Pass.PassVisual).size() == 1
		and e.get_children().filter(func(n: Node) -> bool: return n is Pass.BeetleVisual).size() == 1,
		"one visual per actor and one confirmation owner")
	await start({"presentation": 1, "focus_gesture": 0})
	key(KEY_Q)
	send_key(KEY_F3)
	await wait(2)
	check(k.focused and trial._label.visible and duel._debug_label.visible and not trial.stock, "Developer and Toggle")
	key(KEY_SPACE)
	await wait(6)
	check(not trial.duel.last_window.is_empty() and e._visual.visible and trial.effects.burst.visible
		and e._visual.position != Vector3.UP * 0.8, "developer contact diagnostic and placeholder recoil")
	root.set_meta(Pass.STOCK_META, true)
	await start({"king_asset_root": "res://assets_local/absent_pass02/"})
	key(KEY_SPACE)
	await wait(6)
	check(not trial.king_visual.active and k._visual.visible and e.health == 2
		and trial.effects.impacts == 1, "missing King uses fallback with playable contact")
	await start()
	axis(JOY_AXIS_TRIGGER_LEFT, 0.60)
	pad(JOY_BUTTON_RIGHT_SHOULDER)
	await wait(6)
	check(k.focused and duel.hits_dealt == 1, "synthetic controller Hold and RB")
	axis(JOY_AXIS_TRIGGER_LEFT, 0.30)
	await wait(12)
	pad(JOY_BUTTON_LEFT_SHOULDER)
	await wait()
	check(not k.focused and k.dodging, "LT release and LB recovery cancel")
	await start()
	mouse(MOUSE_BUTTON_LEFT)
	await wait(6)
	check(k.swings == 1 and trial.effects.impacts == 1, "mouse attack")


func sim() -> Array:
	return [k.global_position, k.velocity, k.attack_phase, k.attack_age, k.dodging, k.health,
		k.sword_hits, k.swings, k.focused, e.global_position, e.health, e.state, e.state_time,
		e.strike_dir, e.committed, e.attacks_completed, e.strike_outcome, duel.elapsed]


func feedback() -> void:
	var reference: Array = []
	for mode in [-1, 0, 1]:
		if mode == -1:
			await fresh({"hit_stop_ticks": 0, "focus_mode": Pass.FocusMode.HOLD})
			e.global_position = Vector3.FORWARD * 1.25
		else:
			await start({"feedback": mode, "interruption": 0})
			# Isolate feedback from the intentional 02.1 displacement in the
			# original stationary parity fixture. Real obstruction is tested below.
			bug.state_changed.connect(func() -> void:
				if bug.state == Enemy.State.STRIKE:
					bug._blocked = true)
		e.held = false
		e._enter(Enemy.State.APPROACH)
		key(KEY_SPACE)
		var trace: Array = []
		for i in 76:
			await wait()
			trace.append(sim())
		if mode == -1:
			reference = trace
		else:
			check(trace == reference and e.health == 2 and k.health == 2,
				"tick parity with Pass 01.1 through retaliation, treatment %d" % mode)
			check(trial.effects.swings == mode and trial.effects.impacts == mode and trial.effects.sparks == mode
				and duel.hits_dealt == 1, "one hit despite active overlap, treatment %d" % mode)
	await start({}, 2.0)
	key(KEY_SPACE)
	await wait(13)
	check(trial.effects.swings == 1 and trial.effects.impacts == 0 and trial.effects.sparks == 0
		and k.last_contact == "miss" and trial.bug_visual.hit_age == 6, "miss emits only swing")
	await start()
	key(KEY_SPACE)
	await wait(2)
	key(KEY_SHIFT)
	await wait(6)
	check(k.cancels == 1 and trial.effects.swings == 0 and trial.effects.impacts == 0, "canceled startup silent")
	for cue: String in ["swing_audio", "impact_audio", "spark", "recoil", "hit_pose", "flash"]:
		var options: Dictionary = {}
		options[cue] = false
		await start(options)
		var pos: Vector3 = e.global_position
		key(KEY_SPACE)
		await wait(6)
		var v := trial.bug_visual
		check((trial.effects.swings == 1) == (cue != "swing_audio")
			and (trial.effects.impacts == 1) == (cue != "impact_audio")
			and trial.effects.burst.visible == (cue != "spark")
			and (not v._sprite.position.is_zero_approx() and absf(v._sprite.position.z) > 0.01) == (cue != "recoil")
			and (v.current_anim == v.Anim.HURT) == (cue != "hit_pose")
			and (v._sprite.modulate != Color.WHITE) == (cue != "flash")
			and e.global_position == pos and e.health == 2, "isolated cue switch " + cue)
		await wait(6)
		v._update_visual(0)
		check(v.hit_age == 6 and not trial.effects.burst.visible and is_zero_approx(v._sprite.position.z)
			and v._sprite.modulate == Color.WHITE, "contact settles " + cue)
	check(absf(trial.effects.swing.stream.get_length() - 0.118) < 0.001
		and absf(trial.effects.impact.stream.get_length() - 0.088) < 0.001, "original PCM durations")


func windup() -> void:
	e._enter(Enemy.State.APPROACH)
	e.held = false
	await wait()
	check(e.state == Enemy.State.WINDUP and e.state_time == 0.0, "W0 entry")


func swing_at(start_tick: int, close: bool = false) -> void:
	await wait(start_tick - 1)
	if close:
		move(Vector2.UP)
	key(KEY_SPACE)
	await wait(6)
	move(Vector2.ZERO)
	print("WINDOW  start W%d  active W%d  distance %.4f  HP %d  interrupted %d  committed %s  taken %d" % [
		start_tick, start_tick + 5, k.ground_distance_to(e), e.health, bug.interruptions, e.committed, k.hits_taken])


func boundaries() -> void:
	for at in [9, 10, 11, 25]:
		await start()
		await windup()
		await swing_at(at)
		check(k.attack_age == 5 and e.health == 2 and duel.hits_dealt == 1, "first active at W%d" % (at + 5))
		if at == 9:
			check(bug.interrupted and bug.resistant and bug.interruptions == 1 and not e._telegraph.visible
				and e.state_time == 0 and e.velocity == Vector3.ZERO and e.attacks_completed == 0
				and e.dodges_confirmed == 0 and e.hits_landed == 0, "W14 cancels, separate from strike outcomes")
		else:
			check(bug.interruptions == 0 and e.committed and e._telegraph.visible
				and trial.bug_visual.current_anim == trial.bug_visual.Anim.ATTACK,
				"live threat at W%d" % (at + 5))
			var locked: Vector3 = e.strike_dir
			k.global_position.x += 0.25
			await wait()
			check(e.strike_dir == locked, "direction remains locked")
			if at == 25:
				check(k.health == 2 and e.hits_landed == 1, "W30 retaliation on contact tick")
	await start({}, 1.5)
	await windup()
	await swing_at(9)
	await wait(7)
	check(e.health == 3 and k.last_contact == "miss" and e.committed, "stationary at 1.50 misses all active ages")
	await start({}, 1.5)
	await windup()
	await swing_at(9, true)
	check(e.health == 2 and bug.interrupted and k.ground_distance_to(e) < 1.4, "closing makes W14 reachable")
	await start({}, 1.4)
	await windup()
	await swing_at(9)
	check(bug.interrupted, "1.40 inclusive")
	await start({"interruption": 0})
	await windup()
	await swing_at(9)
	check(e.health == 2 and e.state == Enemy.State.WINDUP and not e.committed, "same feedback, disabled continues")
	await wait()
	k.global_position = Vector3.RIGHT * 3
	await wait(24)
	check(e.state == Enemy.State.RECOVERY and e.state_time == 0 and e.strike_outcome == Enemy.StrikeOutcome.NONE
		and e.attacks_completed == 1, "missed strike enters normal recovery W39")
	await wait(35)
	check(e.state == Enemy.State.RECOVERY, "W74 still open")
	await wait()
	check(e.state == Enemy.State.APPROACH, "W75 end of 36 tick opening")
	await start({}, 1.05)
	await windup()
	await wait(26)
	key(KEY_SHIFT)
	await wait(13)
	check(k.health == 3 and e.dodges_confirmed == 1 and e.attacks_completed == 1
		and not bug.interrupted, "protected dodge spends strike once")
	move(Vector2.UP)
	await wait(18)
	key(KEY_SPACE)
	await wait(6)
	move(Vector2.ZERO)
	check(e.health == 2 and e.state == Enemy.State.RECOVERY and is_equal_approx(e.state_time, 24.0/60)
		and bug.interruptions == 0, "recovery punish preserves normal elapsed time")
	await start({"stop_ticks": 5})
	e.health = 1
	await windup()
	key_edge(KEY_Q, true)
	await swing_at(25)
	await wait(10)
	check(k.health == 3 and not k.focused and e.state == Enemy.State.DEFEATED and not e._telegraph.visible
		and e._collision.disabled and trial.effects.impacts == 1 and trial.effects.sparks == 1
		and trial.bug_visual.current_anim == trial.bug_visual.Anim.DEATH and duel.result == "victory"
		and trial.stopped_ticks == 0 and not bug.interrupted, "W30 lethal prevents retaliation and preserves defeat")
	await start({"stop_ticks": 5})
	k.health = 1
	await windup()
	await swing_at(25)
	check(duel.result == "defeat" and trial._stop_left == 0, "incoming lethal discards scheduled stop immediately")
	key(KEY_SPACE)
	await wait(6)
	check(k.swings == 1 and trial.stopped_ticks == 0 and k.pending == King.Request.NONE, "defeat clears actions")


func pressure() -> void:
	await start()
	e.health = 20
	e.max_health = 20
	k.health = 20
	k.max_health = 20
	await windup()
	var tracking: Color = e._telegraph_material.albedo_color
	await swing_at(9)
	await wait(11)
	check(bug.interrupted and not e._telegraph.visible, "interruption recovery still active at +11")
	await wait()
	check(e.state == Enemy.State.APPROACH and not bug.interrupted, "interruption recovery ends at +12")
	await wait()
	check(bug.protected_tracking() and e._telegraph.visible and not e.committed
		and e._telegraph_material.albedo_color != tracking, "protected tracking distinct from vulnerable and locked")
	var initial: Vector3 = e.strike_dir
	k.global_position.x = 0.15
	await wait(5)
	check(e.strike_dir != initial, "protected tracking still tracks")
	k.global_position.x = 0.0
	key(KEY_SPACE)
	await wait(6)
	check(e.health == 18 and bug.interruptions == 1 and bug.protected_tracking()
		and e._telegraph.visible, "second earliest swing damages without cancel at +24")
	await wait(18)
	check(e.committed and bug.resistant, "resistance survives until actual strike")
	key(KEY_SPACE)
	await wait()
	check(e.state == Enemy.State.STRIKE and not bug.resistant and k.hits_taken == 1,
		"strike at +43 rearms interruption")
	var allowed: bool = true
	var previous: int = 1
	var invariant: bool = true
	for i in 300:
		if k.attack_age == 23:
			key(KEY_SPACE)
		await wait()
		if e.state == Enemy.State.STRIKE:
			allowed = true
		if bug.interruptions > previous:
			invariant = invariant and allowed
			allowed = false
			previous = bug.interruptions
	print("PRESSURE  300 extra ticks  HP ", e.health, "  contacts ", duel.hits_dealt,
		"  interrupted ", bug.interruptions, "  strikes ", e.attacks_completed)
	check(invariant and e.health > 0 and e.attacks_completed >= 3 and bug.interruptions > 1,
		"durable fixture resists repeated cancellation across real strikes")
	await start()
	await windup()
	await swing_at(9)
	for i in 2:
		await wait(18)
		key(KEY_SPACE)
		await wait(6)
	check(duel.result == "victory" and k.health == 2 and bug.interruptions == 1,
		"three-hit victory after retaliation is distinct from suppression")


func pause_checks(stop: int) -> void:
	# Scratch scenes stay local and expire with their handles. R reloads Godot's saved copy.
	var file := FileAccess.create_temp(FileAccess.READ_WRITE, "gk_trial", "tscn")
	var output := FileAccess.create_temp(FileAccess.READ_WRITE, "gk_saved", "tscn")
	file.store_string('[gd_scene format=3]\n[ext_resource type="PackedScene" path="res://game/prototypes/checkpoint_b/pass02.tscn" id="1"]\n[node name="Pass02" instance=ExtResource("1")]\nstop_ticks = %d\n' % stop)
	file.flush()
	var packed := ResourceLoader.load(file.get_path_absolute(), "PackedScene", ResourceLoader.CACHE_MODE_IGNORE)
	var path: String = output.get_path_absolute()
	var wrote: bool = packed != null and ResourceSaver.save(packed, path) == OK
	check(wrote, "Godot saves stop choice %d" % stop)
	if not wrote:
		return
	var saved := ResourceLoader.load(path, "PackedScene", ResourceLoader.CACHE_MODE_IGNORE) as PackedScene
	if saved == null:
		check(false, "could not reload stop fixture %d" % stop)
		return
	await start({}, 1.25, saved)
	check(trial.stop_ticks == stop and trial.hit_stop_ticks == stop, "serialized local stop %d" % stop)
	await windup()
	key_edge(KEY_Q, true)
	await swing_at(9)
	var elapsed: float = duel.elapsed
	var contact_position: Vector3 = k.global_position
	var moment: int = k.input_tick
	var pose: int = trial.bug_visual.current_frame
	check(k.focused and bug.interrupted and e.state_time == 0 and trial.stopped_ticks == 0,
		"contact and interruption complete before pause %d" % stop)
	key_edge(KEY_Q, false)
	stick(Vector2.RIGHT)
	move(Vector2.LEFT)
	var synchronized: bool = true
	for tick in stop:
		await wait()
		synchronized = synchronized and e.state_time == 0 and duel.elapsed == elapsed and k.attack_age == 5 \
			and k.input_tick == moment + tick + 1 and k.global_position == contact_position \
			and bug.interruptions == 1 and trial.bug_visual.hit_age == 0 and trial.effects.burst.visible \
			and trial.bug_visual.current_frame == pose and not k.focused and k.aim == Vector2.RIGHT
	await wait()
	check(synchronized and trial.stopped_ticks == stop and k.attack_age == 6 and k.aim_source == "aim"
		and is_equal_approx(e.state_time, 1.0/60) and is_equal_approx(duel.elapsed - elapsed, 1.0/60)
		and k.global_position.x < 0 and bug.interruptions == 1 and trial.bug_visual.hit_age == 1
		and Engine.time_scale == 1.0, "synchronized stop, held movement, release and first resume %d" % stop)
	move(Vector2.ZERO)
	send_key(KEY_R)
	await scene_changed
	await bind_scene(1.25)
	check(pinned() and trial.stop_ticks == stop and trial.hit_stop_ticks == stop and not bug.resistant
		and not k.focused and trial.stopped_ticks == 0 and trial.effects.impacts == 0, "R resets and retains %d" % stop)
	await start({"stop_ticks": stop})
	await windup()
	await swing_at(10)
	await wait(stop)
	check(e.committed and e._telegraph.visible and not bug.interrupted
		and is_equal_approx(e.state_time, 0.25), "W15 lock and threat survive stop %d" % stop)
	await wait()
	check(e.committed and is_equal_approx(e.state_time, 16.0/60), "W16 advances once after stop %d" % stop)
	await start({"stop_ticks": stop, "presentation": 1})
	await windup()
	await wait(8)
	key(KEY_SPACE)
	await wait(5)
	e.held = true
	await wait()
	check(e.health == 2 and not bug.interrupted and e.state == Enemy.State.WINDUP,
		"held hit causes no pending cancellation %d" % stop)
	if stop:
		await wait()
		send_key(KEY_F4)
		await wait(stop - 1)
	else:
		send_key(KEY_F4)
	await wait()
	check(not e.held and bug.interruptions == 0 and e.state == Enemy.State.WINDUP
		and is_equal_approx(e.state_time, 14.0/60), "F4 release resumes without delayed transition %d" % stop)
	await start({"stop_ticks": stop}, 2.0)
	key_edge(KEY_SPACE, true)
	await wait(11)
	e.global_position = Vector3.FORWARD * 1.25
	await wait()
	check(k.attack_age == 11 and duel.hits_dealt == 1, "late contact age 11 at stop %d" % stop)
	if stop:
		key(KEY_SHIFT)
		await wait()
		check(k.pending == King.Request.NONE and k.attack_age == 11, "late pause evade still too early")
		if stop == 5:
			send_key(KEY_R)
			await scene_changed
			await bind_scene(1.25)
			# Retry reloads the saved five-hit opponent, dropping the legacy fixture.
			check(k.freeze_remaining == 0 and trial._stop_left == 0 and trial.stopped_ticks == 0
				and k.pending == King.Request.NONE and k.health == 3 and e.health == 5
				and e.health == e.max_health and e.damage == 2, "retry mid-stop clears both actors")
			return
	await wait(26)
	key_edge(KEY_SPACE, false)
	check(k.swings == 1 and k.dodges == 0 and trial.stopped_ticks == stop, "held attack never repeats %d" % stop)


func forward_step() -> void:
	var reference: Array = []
	for mode in [Trial.Treatment.EXISTING, Trial.Treatment.COORDINATED]:
		# Complement the stationary comparison with full live motion and damage.
		await start({"feedback": mode, "interruption": 0})
		e.held = false
		e._enter(Enemy.State.APPROACH)
		key(KEY_SPACE)
		var live_trace: Array = []
		for tick in 76:
			await wait()
			live_trace.append(sim())
		if mode == Trial.Treatment.EXISTING:
			reference = live_trace
		else:
			check(live_trace == reference and e.health == 2 and k.health == 2
				and is_equal_approx(e.global_position.z, -0.95), "both treatments match through real lunge and recovery")
		await start({"feedback": mode})
		await windup()
		var origin: Vector3 = e.global_position
		await wait(14)
		check(e._telegraph.visible and not bug._preview.visible and not e.committed,
			"tracking keeps the original readable sector")
		await wait()
		var lock: Vector3 = e.strike_dir
		var rim: AABB = bug._preview.mesh.get_aabb()
		check(e.committed and bug._preview.is_visible_in_tree() and bug._preview.get_parent() == e._telegraph
			and is_equal_approx(rim.end.x, 2.1) and e.strike_reach == 1.8
			and e._telegraph.global_basis.x.is_equal_approx(lock), "W15 maximum 2.10 m strip follows lock")
		k.global_position = origin + lock * 2.11
		await wait(14)
		check(e.global_position == origin and k.health == 3 and bug._preview.visible,
			"no movement or damage through W29")
		var live: bool = true
		var path: PackedStringArray = []
		for age in 9:
			await wait()
			var distance: float = minf(age + 1, 6) * 0.05
			var displacement: Vector3 = e.global_position - origin
			path.append("%.4f" % displacement.dot(lock))
			live = live and displacement.distance_to(lock * distance) < 0.0011 \
				and e.state == Enemy.State.STRIKE and e.strike_dir == lock and not bug._preview.visible \
				and e._telegraph.visible and e._telegraph.global_basis.x.is_equal_approx(lock) \
				and e._telegraph.global_position.is_equal_approx(e.global_position + Vector3.UP * 0.03)
		print("STEP W30-W38  ", path, "  HP ", k.health)
		check(live and k.health == 3 and e.strike_outcome == Enemy.StrikeOutcome.NONE,
			"entry counted once, six steps, three stationary ticks, safe beyond 2.10 m")
		await wait()
		check(not e._telegraph.visible and not bug._preview.visible and e.state == Enemy.State.RECOVERY
			and e.attacks_completed == 1, "W39 ends the live sector")
		await wait(36)
		check(e.state == Enemy.State.APPROACH and e.global_position.distance_to(origin + lock * 0.30) < 0.0011,
			"recovery holds actual final position for 36 ticks")
	await start()
	await windup()
	await wait(15)
	k.global_position = e.global_position + e.strike_dir * 2.075
	await wait(19)
	check(k.health == 3 and is_equal_approx(k.ground_distance_to(e), 1.825), "preview never deals early damage")
	await wait()
	check(k.health == 2 and e.hits_landed == 1 and duel._health_label.text.count("♥") == 2,
		"sixth step reaches 2.075 m with health and HUD updated")
	await wait(4)
	check(k.health == 2 and duel.hits_taken == 1 and e.attacks_completed == 1, "one hit for full overlap")
	for escape: String in ["early", "late", "side"]:
		await start({}, 1.05 if escape == "side" else 1.25)
		await windup()
		var start_tick: int = {"early": 12, "late": 22, "side": 16}[escape]
		await wait(start_tick - 1)
		var origin: Vector3 = e.global_position
		var direction: Vector3 = e.strike_dir
		move(Vector2.RIGHT if escape == "side" else Vector2.DOWN)
		await wait(30 - start_tick)
		if escape == "late":
			move(Vector2.ZERO)
		await wait(10)
		move(Vector2.ZERO)
		check(k.health == (2 if escape == "late" else 3) and e.strike_dir == direction
			and e.global_position.distance_to(origin + direction * 0.30) < 0.0011,
			"locked step and walking response " + escape)


func step_obstruction() -> void:
	await start({}, 0.98)
	await windup()
	await wait(29)
	var origin: Vector3 = e.global_position
	var player: Vector3 = k.global_position
	await wait(2)
	var stopped: Vector3 = e.global_position
	check(bug._blocked and stopped.z > origin.z and stopped.z <= -0.899
		and k.global_position == player and e.hits_landed == 1, "near King limits travel without pushing or crossing")
	move(Vector2.DOWN)
	await wait(7)
	move(Vector2.ZERO)
	check(e.global_position == stopped and k.health == 2, "opening space cannot restore blocked distance")
	await start()
	# Lock diagonally before bringing the fixture close to the east wall.
	k.global_position = e.global_position + Vector3(0.9, 0, 0.9)
	await windup()
	await wait(15)
	var direction: Vector3 = e.strike_dir
	e.global_position = Vector3(5.47, 0.001, 0)
	k.global_position = Vector3.ZERO
	origin = e.global_position
	await wait(18)
	stopped = e.global_position
	var delta: Vector3 = stopped - origin
	check(bug._blocked and stopped.x <= 5.551 and delta.length() > 0.02
		and delta.cross(direction).length() < 0.001, "wall shortens diagonal step without sliding")
	await wait(5)
	check(e.global_position == stopped and e.strike_dir == direction, "no wall drift or steering")


func step_timing() -> void:
	await start({"presentation": Trial.Presentation.DEVELOPER})
	await windup()
	await wait(30)
	var stopped: Vector3 = e.global_position
	send_key(KEY_F4)
	await wait(4)
	check(e.held and e.global_position == stopped and e.state_time == 0.0, "hold freezes step after entry")
	send_key(KEY_F4)
	await wait()
	check(not e.held and is_equal_approx(e.global_position.z - stopped.z, 0.05), "release resumes one step")
	send_key(KEY_R)
	await scene_changed
	await bind_scene(1.25)
	check(e.state == Enemy.State.IDLE and not bug._blocked and not bug._preview.visible
		and not bug.resistant and e.hits_landed == 0 and k.health == 3
		and trial.roll_timing == Visual.Timing.SLOW_CENTER, "retry mid-step clears the encounter")
	await start({"stop_ticks": 5})
	await windup()
	await swing_at(25)
	stopped = e.global_position
	check(is_equal_approx(stopped.z, -1.20) and e.hits_landed == 1, "same-tick contact moves once before pause")
	await wait(5)
	check(e.global_position == stopped and e.state_time == 0 and k.attack_age == 5, "stop holds step and strike together")
	await wait(5)
	check(is_equal_approx(e.global_position.z, -0.95) and k.health == 2 and e.hits_landed == 1,
		"stop resumes remaining five steps without a second hit")
	await start()
	# Roll into a wall so the King remains inside the live sector after protection ends.
	k.global_position.z = 5.54
	e.global_position.z = 4.29
	await windup()
	await wait(26)
	key(KEY_SHIFT)
	await wait(4)
	check(k.health == 3 and e.strike_outcome == Enemy.StrikeOutcome.DODGED, "roll contacts moving sector during protection")
	await wait(7)
	check(not k.is_invulnerable() and e.state == Enemy.State.STRIKE and Sector.contains(
		e.global_position, e.strike_dir, e.strike_reach, e.strike_arc_degrees, k.global_position),
		"King overlaps after protection ends")
	await wait(2)
	check(k.health == 3 and e.dodges_confirmed == 1 and e.hits_landed == 0, "spent strike stays spent")
	await start()
	await windup()
	var origin: Vector3 = e.global_position
	await swing_at(9)
	await wait(42)
	check(e.global_position == origin and e.committed and bug.resistant, "canceled windup never steps")
	await wait()
	check(is_equal_approx(e.global_position.z - origin.z, 0.05) and not bug.resistant,
		"protected retaliation starts stepping on +43")
	await start()
	e.health = 1
	await windup()
	origin = e.global_position
	await swing_at(25)
	check(e.global_position == origin and k.health == 3 and not bug._preview.visible, "lethal W30 prevents even first step")
	await start()
	e.health = 1
	await windup()
	await swing_at(27)
	stopped = e.global_position
	await wait(8)
	check(duel.result == "victory" and k.health == 2 and is_equal_approx(stopped.z, -1.15)
		and e.global_position == stopped and not e._telegraph.visible, "mid-step lethal prevents further travel")


func repeated_presses() -> void:
	for scenario: String in ["close", "retreat", "late_edge", "rush"]:
		await start({}, 1.48 if scenario == "late_edge" else 1.25)
		e.held = false
		if scenario == "rush":
			k.global_position = Vector3.BACK * 3.0
			e.global_position = Vector3.FORWARD * 3.0
			move(Vector2.UP)
		else:
			e._enter(Enemy.State.APPROACH)
		var contacts: Array[int] = []
		var strike: int = -1
		var damage: int = -1
		var death: int = -1
		var cadence: int = 7 if scenario == "rush" else 4
		var offset: int = 4 if scenario == "rush" else 0
		if scenario == "retreat":
			key_edge(KEY_Q, true)
		for t in 125:
			if scenario == "retreat":
				if t == 37:
					move(Vector2.DOWN)
				if t == 47:
					move(Vector2.ZERO)
				if t == 60:
					move(Vector2.UP)
			if scenario == "late_edge":
				if t == 9:
					move(Vector2.UP)
				if t == 12:
					move(Vector2.ZERO)
			if t >= offset and (t - offset) % cadence == 0:
				send_key(KEY_SPACE)
			await wait()
			if k.sword_hits > contacts.size():
				contacts.append(t)
			if e.state == Enemy.State.STRIKE and strike < 0:
				strike = t
			if k.hits_taken and damage < 0:
				damage = t
			if not e.is_alive():
				death = t
				break
		move(Vector2.ZERO)
		print("PRESS ", scenario, " contacts ", contacts, " strike ", strike, " damage ", damage, " death ", death)
		var clean: bool = scenario in ["late_edge", "rush"]
		check(duel.result == "victory" and bug.interruptions == 1 and e.health == 0
			and k.health == (3 if clean else 2) and duel._health_label.text.count("♥") == k.health,
			"repeated discrete attacks and HUD " + scenario)
		if clean:
			check(strike == -1 and damage == -1 and death - contacts[0] == (42 if scenario == "late_edge" else 43),
				"late first contact kills before player-first retaliation " + scenario)
		else:
			check(strike == 48 and damage == (50 if scenario == "retreat" else 48)
				and death == (77 if scenario == "retreat" else 53), "live position decides contact " + scenario)


func requests(stop: int, evade: bool) -> void:
	await start({"stop_ticks": stop})
	var action: Key = KEY_SHIFT if evade else KEY_SPACE
	var kind: int = King.Request.EVADE if evade else King.Request.ATTACK
	var legal: int = 18 if evade else 24
	var execution: int = legal - 5 + stop
	var name: String = "evade" if evade else "attack"
	key(KEY_SPACE)
	await wait(5)
	var zero: int = k.input_tick + 1
	var trace: PackedStringArray = []
	var ok: bool = true
	# Sample on the contact step before collision, every held tick, first resume,
	# last excluded tick, and first admissible tick. The latter executes unaided.
	for t in range(execution + 1):
		var sample: bool = t <= stop + 1 or t == execution - 6 or t == execution - 5
		if sample:
			key(action)
			ok = ok and (k._evade_pressed if evade else k._attack_pressed)
		await wait()
		var did_execute: bool = k.dodges == 1 if evade else k.swings == 2
		var age: int = 5 + maxi(0, t - stop)
		ok = ok and k.input_tick == zero + t and did_execute == (t == execution)
		if t < execution:
			ok = ok and k.attack_age == age
		var queued: bool = t >= execution - 5 and t < execution
		ok = ok and k.pending == (kind if queued else King.Request.NONE)
		if sample or did_execute:
			var status: String = "executed" if did_execute else ("accepted" if queued else "rejected")
			trace.append("T+%d/a%d %s" % [t, age, status])
	print("INPUT  stop=%d %s  sampled %d  accepted 1  rejected %d  expired 0  executed 1  %s" % [
		stop, name, trace.size() - 1, trace.size() - 2, ", ".join(trace)])
	check(ok, "request trace %s stop %d" % [name, stop])
	# A natural active contact is too early for a valid queued follow-up. Inject
	# a previously accepted request with one remaining tick to test expiry alone.
	await start({"stop_ticks": stop})
	key(KEY_SPACE)
	await wait(5)
	k.pending = kind
	k.expiry = k.input_tick + 2
	await wait()
	var pending_at_contact: bool = k.pending == kind
	await wait()
	print("EXPIRY  injected stop=%d %s T+1/a%d remaining=%d" % [stop, name, k.attack_age, k.pending])
	check(pending_at_contact and k.pending == King.Request.NONE and k.swings == 1 and k.dodges == 0
		and k.attack_age == (5 if stop else 6), "expiry at exact input boundary %s %d" % [name, stop])


func rolls() -> void:
	var schedules: Array = [
		[0, 0, 1, 2, 3, 4, 5, 6, 6, 7, 8, 9, 10, 11, 12],
		[1, 2, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 11, 12],
		[1, 3, 3, 4, 5, 5, 6, 7, 7, 8, 9, 9, 10, 11, 12]]
	for scenario: String in ["rest", "move", "wall", "attack"]:
		var reference: Array = []
		for mode in [-1, 0, 1, 2]:
			if mode == -1:
				await fresh({"roll_playback_speed": 0.8, "hit_stop_ticks": 0}, 0, true)
			else:
				await start({"roll_timing": mode}, 4.0)
			var visual := arena.king_visual
			k.global_position = Vector3(5, 0, 0) if scenario == "wall" else Vector3.ZERO
			move(Vector2.RIGHT)
			key(KEY_SHIFT)
			var physics: Array = []
			var frames: Array = []
			var invariant: bool = true
			for age in 43:
				if age == 1 and scenario in ["rest", "attack"]:
					move(Vector2.ZERO)
				if age == 7 and scenario == "attack":
					key(KEY_SPACE)
				await wait()
				physics.append([k.global_position, k.velocity, k.dodging, k.is_invulnerable(),
					k._ready_in, k.attack_phase, k.swings])
				invariant = invariant and k.dodging == (age < 12) and k.is_invulnerable() == (age >= 3 and age < 10) \
					and k._ready_in == maxi(0, 42 - age)
				if age == 11:
					invariant = invariant and (k.global_position.x < 5.56 if scenario == "wall" else
						is_equal_approx(k.global_position.x, 1.75))
				if age == 12:
					invariant = invariant and (scenario != "attack" or k.swings == 1 and k.attack_age == 0) \
						and (scenario != "move" or k.velocity.x > 0)
				if age <= 15 and visual.active:
					visual._update_visual(0)
					frames.append(visual.current_frame if visual.current_clip == "roll" else visual.current_clip)
			if mode == -1:
				reference = physics
				continue
			check(invariant and physics == reference, "roll mechanical trace %s mode %d" % [scenario, mode])
			if visual.active:
				var end: int = schedules[mode].size() if scenario == "rest" else 12
				print("ROLL  ", scenario, "  ", mode, "  ", frames)
				check(frames.slice(0, end) == schedules[mode].slice(0, end) and frames[end] is String,
					"authored pose sequence and handoff %s mode %d" % [scenario, mode])
			else:
				skipped += 1
				print("SKIP  local roll art absent ", scenario, " ", mode)
	for outcome: String in ["hurt", "death"]:
		await start({}, 4.0)
		key(KEY_SHIFT)
		await wait(12)
		if trial.king_visual.active:
			trial.king_visual._update_visual(0)
			k.take_enemy_hit(1 if outcome == "hurt" else 3)
			await wait()
			trial.king_visual._update_visual(0)
			check(trial.king_visual.current_clip == outcome, "tail yields to " + outcome)
		else:
			skipped += 1
			print("SKIP  local roll tail ", outcome)
