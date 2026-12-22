extends "res://game/prototypes/checkpoint_b/combat_refinement.gd"
## Only this scene consumes the new controls. P007 and P006 still own their
## historical actions, including Space (attack) and RB (focus).

const PassKing := preload("res://game/prototypes/checkpoint_b/pass01_king.gd")
const PassVisual := preload("res://game/prototypes/checkpoint_b/pass01_king_visual.gd")

enum FocusMode { TOGGLE, HOLD }

@export_group("Pass 01 comparisons")
@export var focus_mode: FocusMode = FocusMode.TOGGLE
@export_range(0.6, 1.0, 0.05) var roll_playback_speed: float = 0.8
@export var relative_locomotion: bool = false
@export_range(0.6, 1.0, 0.01) var active_mobility: float = 0.7
@export_range(0, 4) var hit_stop_ticks: int = 0
@export var contextual_evade: bool = false

var _stop_left: int
var stopped_ticks: int
var _frozen: bool
var _stick: Vector2
var _stick_engaged: bool
var _trigger_down: bool
var _q_down: bool
var _mouse_held: bool
var _pad_id: int = -1
@onready var actor: PassKing = $P007/King


func _ready() -> void:
	stock = bool(get_tree().root.get_meta(STOCK_META, true))
	profile_index = current_profile_index(get_tree())
	apply_profile(PROFILES[profile_index])
	actor.relative_travel = relative_locomotion
	actor.active_scale = active_mobility
	actor.contextual = contextual_evade
	var visual := PassVisual.new()
	visual.roll_speed = roll_playback_speed
	king_visual = visual
	king_visual.name = "Pass01KingVisual"
	king_visual.asset_root = king_asset_root
	actor.add_child(king_visual)
	beetle_visual = BeetleVisual.new()
	beetle_visual.name = "E1BeetleVisual"
	_p007.get_node("TrainingEnemy").add_child(beetle_visual)
	king_visual.set_stock_visible(stock)
	beetle_visual.set_stock_visible(stock)
	actor.sword_hit.connect(_on_contact)
	Input.joy_connection_changed.connect(_on_pad_changed)
	get_window().focus_exited.connect(_reset_input)
	_label.offset_bottom = -58
	_label.offset_top = -140
	_label.add_theme_font_size_override("font_size", 15)


func _on_pad_changed(device: int, connected: bool) -> void:
	if not connected and device == _pad_id:
		_reset_input()


func _reset_input() -> void:
	actor.clear_requests()
	if focus_mode == FocusMode.HOLD:
		actor.set_focus_held(false)
	_q_down = false
	actor.aim = Vector2.ZERO
	_stick = Vector2.ZERO
	_stick_engaged = false
	_mouse_held = false
	_trigger_down = false
	_pad_id = -1


func _focus_edge(pressed: bool, other_held: bool) -> void:
	if focus_mode == FocusMode.TOGGLE:
		if pressed:
			actor.press(false, false, true)
	elif not other_held:
		# Treat overlapping Q and LT holds as one gesture. Only the first
		# press may acquire, and the last release ends the gesture.
		actor.set_focus_held(pressed)


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key := event as InputEventKey
		if key.echo:
			return
		if key.physical_keycode == KEY_Q and key.pressed != _q_down:
			_q_down = key.pressed
			_focus_edge(_q_down, _trigger_down)
		elif key.pressed:
			actor.press(key.physical_keycode in [KEY_SPACE, KEY_J], key.physical_keycode == KEY_SHIFT, false)
	elif event is InputEventMouseButton:
		var button := event as InputEventMouseButton
		if button.button_index == MOUSE_BUTTON_RIGHT:
			_mouse_held = button.pressed
		elif button.button_index == MOUSE_BUTTON_LEFT and button.pressed:
			actor.press(true, false, false)
	elif event is InputEventJoypadButton and event.is_pressed():
		var pad := event as InputEventJoypadButton
		_pad_id = pad.device
		actor.press(pad.button_index == JOY_BUTTON_RIGHT_SHOULDER,
			pad.button_index == JOY_BUTTON_LEFT_SHOULDER, false)
	elif event is InputEventJoypadMotion:
		var motion := event as InputEventJoypadMotion
		_pad_id = motion.device
		match motion.axis:
			JOY_AXIS_RIGHT_X:
				_stick.x = motion.axis_value
			JOY_AXIS_RIGHT_Y:
				_stick.y = motion.axis_value
			JOY_AXIS_TRIGGER_LEFT:
				var down: bool = motion.axis_value > 0.35 if _trigger_down else motion.axis_value >= 0.55
				if down != _trigger_down:
					_trigger_down = down
					_focus_edge(down, _q_down)


func cursor_direction(camera: Camera3D, pixel: Vector2) -> Vector2:
	var origin: Vector3 = camera.project_ray_origin(pixel)
	var ray: Vector3 = camera.project_ray_normal(pixel)
	var plane := Plane(Vector3.UP, actor.global_position.y)
	var point: Variant = plane.intersects_ray(origin, ray)
	if point == null:
		return Vector2.ZERO
	var offset: Vector3 = (point as Vector3) - actor.global_position
	return Vector2(offset.x, offset.z).normalized() if offset.length() >= 0.05 else Vector2.ZERO


func _on_contact(_target: Node3D) -> void:
	if not actor.finished:
		_stop_left = hit_stop_ticks


func _physics_process(_delta: float) -> void:
	# The wrapper runs before both bodies. Finish the contact tick, including an
	# incoming strike, then stop both sides together. Input and retry stay live.
	if actor.finished:
		_stop_left = 0
	actor.freeze_remaining = _stop_left
	if _frozen != (_stop_left > 0):
		_frozen = _stop_left > 0
		if is_instance_valid(actor.opponent):
			beetle_visual.set_process(not _frozen)
		king_visual.set_process(not _frozen)
	if _frozen:
		stopped_ticks += 1
		_stop_left -= 1
	_stick_engaged = _stick.length() >= (0.2 if _stick_engaged else 0.3)
	actor.aim = Vector2.ZERO
	if _mouse_held:
		actor.aim = cursor_direction($P007/Camera, get_viewport().get_mouse_position())
	if actor.aim == Vector2.ZERO and _stick_engaged:
		actor.aim = _stick.normalized()


func _process(_delta: float) -> void:
	var art: String = "stock" if stock and king_visual.active else "placeholder"
	if stock and not king_visual.active:
		art = "King art missing"
	var lines: PackedStringArray = [
		"PASS 01.1    %s   •   %s    |    F7 art    F9 movement" % [PROFILES[profile_index]["name"], art],
		"Focus %s    Roll %d%%" % [FocusMode.keys()[focus_mode].capitalize(), roundi(roll_playback_speed * 100)],
		"Travel %s    Strike %d%%    Stop %dt    Evade %s" % [
			"relative" if relative_locomotion else "normal", roundi(active_mobility * 100), hit_stop_ticks,
			"context" if contextual_evade else "simple"],
	]
	_label.text = "\n".join(lines)
