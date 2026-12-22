extends "res://game/prototypes/checkpoint_b/refinement_king.gd"
## Pass 01 owns the entire player tick. The inherited loop would resample P007 controls
## and move twice. Keep the typed actor, health, signals, focus counters and sector.

enum Request { NONE, ATTACK, EVADE }
enum Step { DODGE, ROLL, BACKSTEP, SPOT }

@export_group("Pass 01 candidates")
@export_range(0.08, 0.12, 0.01) var buffer_seconds: float = 0.10
@export_range(0.0, 90.0) var correction_degrees: float = 30.0
@export_range(0.1, 1.0) var backstep_scale: float = 0.7
@export_range(0.1, 1.0) var retreat_scale: float = 0.8

var relative_travel: bool
var active_scale: float = 0.7
var contextual: bool
var finished: bool
var aim: Vector2
var aim_source: String = "last"
var step_kind: Step = Step.DODGE
var attack_age: int = 0
var evade_age: int = 0
var freeze_remaining: int
var input_tick: int = 0
var pending: Request = Request.NONE
var expiry: int = 0
var _pending_dir: Vector3
var _pending_step: Step
var _attack_pressed: bool
var _evade_pressed: bool
var _toggle: bool
var _heading_at_start: Vector3
var _ready_in: int = 0
var _swing_start_hits: int
var last_contact: String = ""
var _walk_velocity: Vector3


func ticks(seconds: float) -> int:
	return ceili(seconds * Engine.physics_ticks_per_second - TIME_EPSILON)


func _seconds(age: int) -> float:
	return float(age) / Engine.physics_ticks_per_second


func press(attack: bool, evade: bool, focus: bool) -> void:
	_attack_pressed = _attack_pressed or attack
	_evade_pressed = _evade_pressed or evade
	_toggle = _toggle != focus


func set_focus_held(held: bool) -> void:
	# Consume the acquisition edge once in _orient. Release also cancels
	# a pending acquisition during hit-stop or a tap between physics ticks.
	_toggle = held and not focused
	if not held and focused:
		release_focus(FOCUS_RELEASE_PRESS)


func clear_requests() -> void:
	_attack_pressed = false
	_evade_pressed = false
	_toggle = false
	pending = Request.NONE


func _physics_process(delta: float) -> void:
	if finished or is_defeated:
		# Complete the killing swing visually without allowing further contacts.
		if finished and not is_defeated and attack_phase != AttackPhase.IDLE:
			_advance_actions()
		velocity = Vector3.ZERO
		clear_requests()
		return
	input_tick += 1
	_input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if freeze_remaining > 0:
		_arbitrate()
		return
	_advance_actions()
	_orient()
	_arbitrate()
	if dodging:
		_move_evade()
	else:
		_move_player(delta)
	if attack_phase == AttackPhase.ACTIVE and _focus_candidate_ok(opponent):
		_resolve_sword_hits()
	if sword_hits > _swing_start_hits:
		last_contact = "hit"
	validate_focus()
	if focused:
		focused_time += delta


func _orient() -> void:
	var had_selection: bool = focused
	validate_focus()
	if _toggle and (not had_selection or focused):
		toggle_focus()
	_toggle = false
	var bearing := Vector2(gameplay_facing.x, gameplay_facing.z)
	aim_source = "last"
	if not aim.is_zero_approx():
		bearing = aim.normalized()
		aim_source = "aim"
	elif focused:
		var gap: Vector3 = focus_target.global_position - global_position
		var offset := Vector2(gap.x, gap.z)
		if offset.length() >= FOCUS_MIN_OFFSET:
			bearing = offset.normalized()
		aim_source = "focus"
	elif _input.length() >= facing_deadzone:
		bearing = _input.normalized()
		aim_source = "move"
	_set_gameplay_facing(bearing)
	facing_index = snap_index(bearing)
	facing_dir = gameplay_facing
	_facing_cue.rotation.y = CombatSector.yaw_for(gameplay_facing)
	_facing_cue_material().albedo_color = FOCUS_CUE_COLOR if aim_source == "focus" else FREE_CUE_COLOR
	if absf(bearing.x) >= facing_threshold:
		_visual.flip_h = bearing.x < 0
	if attack_phase == AttackPhase.WINDUP and attack_age < ticks(sword_windup * 0.5):
		var limit: float = deg_to_rad(correction_degrees)
		var turn: float = _heading_at_start.signed_angle_to(gameplay_facing, Vector3.UP)
		attack_dir = _heading_at_start.rotated(Vector3.UP, clampf(turn, -limit, limit))
		_sword_arc.rotation.y = CombatSector.yaw_for(attack_dir)


func update_facing_toward_target() -> void:
	# toggle_focus calls this during selection. Resolve once after the toggle so
	# acquiring during manual aim cannot overwrite even the remembered bearing.
	pass


func _advance_actions() -> void:
	_ready_in = maxi(0, _ready_in - 1)
	dodge_cooldown_left = _seconds(_ready_in)
	if dodging:
		evade_age += 1
		dodge_elapsed = _seconds(evade_age)
		if evade_age >= ticks(dodge_duration):
			dodging = false
			velocity = Vector3.ZERO
			_visual.modulate = Color.WHITE
	if attack_phase != AttackPhase.IDLE:
		attack_age += 1
		attack_elapsed = _seconds(attack_age)
		if attack_age >= ticks(attack_total()):
			_end_attack()
		elif attack_age >= ticks(sword_windup + sword_active):
			if attack_phase == AttackPhase.ACTIVE and sword_hits == _swing_start_hits:
				last_contact = "miss"
			attack_phase = AttackPhase.RECOVERY
		elif attack_age >= ticks(sword_windup):
			attack_phase = AttackPhase.ACTIVE
		_show_arc()


func _attack_wait() -> int:
	if dodging:
		return ticks(dodge_duration) - evade_age
	if attack_phase != AttackPhase.IDLE:
		return ticks(attack_total()) - attack_age
	return 0


func _evade_wait() -> int:
	if dodging:
		return maxi(_ready_in, ticks(dodge_duration) - evade_age)
	if attack_phase == AttackPhase.IDLE:
		return _ready_in
	if attack_phase == AttackPhase.WINDUP and attack_age + _ready_in < ticks(sword_windup):
		return _ready_in
	var unlock: int = ticks(attack_total() - minf(dodge_cancel_window, sword_recovery))
	return maxi(_ready_in, unlock - attack_age)


func _arbitrate() -> void:
	if input_tick >= expiry:
		pending = Request.NONE
	# Age advances on the first resumed tick. Expiry uses real input ticks.
	var delay: int = maxi(0, freeze_remaining - 1)
	var evade_wait: int = maxi(freeze_remaining, _evade_wait() + delay)
	var attack_wait: int = maxi(freeze_remaining, _attack_wait() + delay)
	# Decide executable requests together, including a pending action becoming
	# legal this tick. An impossible fresh press must not displace a valid one.
	if evade_wait == 0 and (_evade_pressed or pending == Request.EVADE):
		if _evade_pressed:
			_capture_step()
		_start_evade()
	elif attack_wait == 0 and (_attack_pressed or pending == Request.ATTACK):
		_start_attack()
	else:
		var lifetime: int = ticks(buffer_seconds)
		if _evade_pressed and evade_wait < lifetime:
			_capture_step()
			pending = Request.EVADE
			expiry = input_tick + lifetime
		elif _attack_pressed and attack_wait < lifetime:
			pending = Request.ATTACK
			expiry = input_tick + lifetime
	_attack_pressed = false
	_evade_pressed = false


func _start_attack() -> void:
	pending = Request.NONE
	attack_age = 0
	_swing_start_hits = sword_hits
	last_contact = ""
	_heading_at_start = gameplay_facing
	super.try_attack()


func _capture_step() -> void:
	var neutral: bool = _input.length() < facing_deadzone
	_pending_dir = -gameplay_facing if neutral else Vector3(_input.x, 0, _input.y).normalized()
	_pending_step = Step.DODGE
	if not contextual:
		return
	var dot: float = _pending_dir.dot(gameplay_facing)
	if neutral:
		_pending_step = Step.SPOT
	elif aim_source in ["move", "last"] or dot >= sqrt(0.5) - TIME_EPSILON:
		_pending_step = Step.ROLL
	elif dot <= -sqrt(0.5) + TIME_EPSILON:
		_pending_step = Step.BACKSTEP


func _start_evade() -> void:
	pending = Request.NONE
	var canceled: bool = attack_phase != AttackPhase.IDLE
	if canceled:
		if attack_phase == AttackPhase.WINDUP:
			last_contact = "canceled"
		_end_attack()
		cancels += 1
	step_kind = _pending_step
	dodge_dir = _pending_dir
	dodging = true
	dodge_elapsed = 0.0
	evade_age = 0
	_ready_in = ticks(dodge_cooldown)
	dodge_cooldown_left = _seconds(_ready_in)
	_walk_velocity = Vector3.ZERO
	dodges += 1
	if focused:
		dodges_focused += 1
	dodge_started.emit(canceled)


func is_invulnerable() -> bool:
	return dodging and evade_age >= ticks(iframe_start) and evade_age < ticks(iframe_end)


func _move_evade() -> void:
	var distance: float = dodge_distance
	if step_kind == Step.SPOT:
		distance = 0.0
	elif step_kind == Step.BACKSTEP:
		distance *= backstep_scale
	velocity = dodge_dir * (distance / _seconds(ticks(dodge_duration)))
	move_and_slide()
	_visual.modulate = Color(0.45, 0.8, 1.0) if is_invulnerable() else Color(0.75, 0.9, 1.0)


func _move_player(delta: float) -> void:
	var move := Vector3(_input.x, 0, _input.y)
	var rate: float = acceleration if move != Vector3.ZERO else deceleration
	_walk_velocity = _walk_velocity.move_toward(move * move_speed, rate * delta)
	var scale_factor: float = 1.0
	if relative_travel and aim_source in ["aim", "focus"]:
		scale_factor = lerpf(1.0, retreat_scale, maxf(0.0, -move.normalized().dot(gameplay_facing)))
	if attack_phase == AttackPhase.ACTIVE:
		scale_factor *= active_scale
	elif attack_phase == AttackPhase.RECOVERY:
		var progress: float = (attack_elapsed - sword_windup - sword_active) / sword_recovery
		scale_factor *= lerpf(active_scale, 1.0, smoothstep(0.0, 1.0, progress))
	velocity = _walk_velocity * scale_factor
	if move_and_slide():
		_walk_velocity = velocity / scale_factor
