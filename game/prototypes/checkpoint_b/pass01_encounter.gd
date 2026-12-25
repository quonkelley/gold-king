extends "res://game/prototypes/p007_combat_foundation.gd"
## Keep P007 health, retry, feedback and the training opponent. No A/B mode
## in Pass 01. The selected opponent and actual aim can diverge.

const PassKing := preload("res://game/prototypes/checkpoint_b/pass01_king.gd")

var _holding_for_stop: bool
var _held_before_stop: bool
var _coverage: MeshInstance3D
var _point: MeshInstance3D
@onready var _actor: PassKing = $King


func _ready() -> void:
	super()
	control_mode = MODE_B
	king.focus_available = true
	_prompt_label.text = ""
	_health_label.add_theme_font_size_override("font_size", 18)
	_mode_label.add_theme_font_size_override("font_size", 16)
	_mode_label.offset_top = 50
	_mode_label.offset_bottom = 78
	_debug_label.add_theme_font_size_override("font_size", 14)
	$HUD/ControlsLabel.add_theme_font_size_override("font_size", 15)
	$HUD/ControlsLabel.text = "WASD/LS Move    RMB/RS Aim    Q/LT Focus    Space/J/LMB/RB Attack    Shift/LB Evade    R/Back Retry    F3 Info    F4 Hold"
	_coverage = CombatSector.add_indicator(king, "Coverage", king.sword_reach,
		king.sword_arc_degrees, Color(0.9, 0.8, 0.4, 0.18), 0.045)
	_point = CombatSector.add_indicator(enemy, "HitPoint", 0.055, 360.0, Color.MAGENTA, 0.01)
	var material := _point.material_override as StandardMaterial3D
	material.no_depth_test = true
	material.render_priority = 3
	_point.visible = false
	_coverage.visible = false


func _physics_process(delta: float) -> void:
	# Re-enabling physics processing mid-tick delays the first resumed update.
	# Use the enemy's existing hold instead so both clocks restart together.
	var frozen: bool = _actor.freeze_remaining > 0
	if frozen != _holding_for_stop and is_instance_valid(enemy):
		if frozen:
			_held_before_stop = enemy.held
		enemy.held = frozen or _held_before_stop
		_holding_for_stop = frozen
	if not frozen:
		super(delta)


func _unhandled_input(event: InputEvent) -> void:
	if _holding_for_stop and event is InputEventKey:
		var key := event as InputEventKey
		if key.physical_keycode == HOLD_ENEMY_KEY and key.pressed and not key.echo:
			_held_before_stop = not _held_before_stop
			return
	if event is InputEventKey and (event as InputEventKey).physical_keycode == MODE_KEY:
		return
	super(event)


func _update_focus_feedback() -> void:
	_place_focus_marker()
	_mode_label.modulate = Color(0.45, 1.0, 1.0) if king.focused else Color.WHITE


func _process(_delta: float) -> void:
	_place_focus_marker()
	var status: String = "Ready" if _actor.dodge_cooldown_left <= 0 else "%.2fs" % _actor.dodge_cooldown_left
	if king.dodging:
		status = PassKing.Step.keys()[_actor.step_kind] + ("  protected" if king.is_invulnerable() else "")
	_mode_label.text = "%s   /   %s\nEvade  %s" % [
		"Selected" if king.focused else "Free", _actor.aim_source, status]
	_coverage.visible = _debug_label.visible and king.attack_phase == CombatKing.AttackPhase.IDLE
	_coverage.rotation.y = CombatSector.yaw_for(_actor.gameplay_facing)
	if is_instance_valid(_point):
		_point.visible = _debug_label.visible
	if _debug_label.visible:
		_debug_label.text = debug_text()


func debug_text() -> String:
	var lines: PackedStringArray = [
		"%.2fs   %s" % [elapsed, "HELD" if is_instance_valid(enemy) and enemy.held else ""],
		"Live %.1f°   Sprite %d" % [rad_to_deg(Vector2(_actor.gameplay_facing.x,
			_actor.gameplay_facing.z).angle()), _actor.display_facing_index],
		"Sword %s   %.3fs   %s" % [ATTACK_PHASE_NAMES[king.attack_phase], king.attack_elapsed, _actor.last_contact],
		"Pending %s   %d ticks" % [PassKing.Request.keys()[_actor.pending],
			maxi(_actor.expiry - _actor.input_tick, 0) if _actor.pending != PassKing.Request.NONE else 0],
		"Swings %d   Hits %d   Cancels %d" % [king.swings, king.sword_hits, king.cancels],
		"Magenta = enemy foot point",
	]
	if is_instance_valid(enemy):
		var dir: Vector3 = _actor.gameplay_facing if king.attack_phase == CombatKing.AttackPhase.IDLE else king.attack_dir
		var inside: bool = CombatSector.contains(king.global_position, dir, king.sword_reach,
			king.sword_arc_degrees, enemy.global_position)
		lines.append("%.2f / %.2f m   %s sector" % [king.ground_distance_to(enemy), king.sword_reach,
			"inside" if inside else "outside"])
		lines.append("Sector %.1f°   Enemy %s" % [rad_to_deg(Vector2(dir.x, dir.z).angle()), ENEMY_STATE_NAMES[enemy.state]])
	return "\n".join(lines)


func _finish(outcome: String, prompt: String) -> void:
	if result != "":
		return
	result = outcome
	_actor.finished = true
	_actor.clear_requests()
	_prompt_label.text = prompt
	result_line = "Pass 01.1 | %s | %.2fs | swings %d | hits %d | taken %d | dodges %d | cancels %d | %s" % [
		result, elapsed, king.swings, hits_dealt, hits_taken, king.dodges, king.cancels, tuning_text()]
	var wrapper: Node = get_parent()
	result_line += " | profile %d | relative %s | active %.2f | stop %dt (%d held) | context %s" % [
		wrapper.get("profile_index"), _actor.relative_travel, _actor.active_scale, wrapper.get("hit_stop_ticks"),
		wrapper.get("stopped_ticks"), _actor.contextual]
	result_line += " | focus %s | roll %.2fx" % [wrapper.get("focus_mode"), wrapper.get("roll_playback_speed")]
	print(result_line)
