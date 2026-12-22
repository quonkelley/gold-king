extends "res://game/prototypes/checkpoint_b/pass01_encounter.gd"

const Beetle := preload("res://game/prototypes/checkpoint_b/pass02_enemy.gd")
signal confirmed(terminal: bool)
signal ended

var developer: bool
var last_window: String
@onready var beetle: Beetle = $TrainingEnemy


func configure(show_info: bool) -> void:
	developer = show_info
	$HUD/ControlsLabel.visible = developer
	_mode_label.visible = developer
	_debug_label.visible = false
	$King/FootMarker.visible = developer
	$TrainingEnemy/FootMarker.visible = developer
	$TrainingEnemy/HealthLabel.visible = developer
	_prompt_label.offset_top = 60
	_prompt_label.offset_bottom = 100


func _unhandled_input(event: InputEvent) -> void:
	if developer or event.is_action_pressed("restart_test"):
		super(event)


func _popup(at: Vector3, text: String, color: Color) -> void:
	if developer:
		super(at, text, color)


func _on_enemy_hit_taken() -> void:
	super()
	beetle.note_damage()
	confirmed.emit(not beetle.is_alive())


func _on_sword_hit(_target: Node3D) -> void:
	# Resolve all feedback from hit_taken, including the original treatment.
	pass


func original_hit() -> void:
	_hit_sound.play()
	_popup(enemy.global_position, "HIT", Color(1.0, 0.92, 0.4))


func _finish(outcome: String, prompt: String) -> void:
	if result != "":
		return
	result = outcome
	_actor.finished = true
	_actor.clear_requests()
	_prompt_label.text = prompt
	result_line = "Pass 02 | %s | %.2fs | hits %d | taken %d | interrupted %d | completed %d" % [
		result, elapsed, hits_dealt, hits_taken, beetle.interruptions, beetle.attacks_completed]
	if developer:
		print(result_line)
	ended.emit()


func debug_text() -> String:
	return super() + "\nInterruptions %d   Protected %s   %s" % [
		beetle.interruptions, beetle.resistant, last_window]


func record_window(age: int, distance: float, contact: bool) -> void:
	var phase: String = ENEMY_STATE_NAMES[beetle.state]
	if beetle.state == Beetle.State.WINDUP:
		var tick: int = roundi(beetle.state_time * Engine.physics_ticks_per_second) + (0 if beetle.held else 1)
		phase = "W%d" % tick
	last_window = "%s  sword +%d  %.3fm  %s" % [
		phase, age, distance, "hit" if contact else "outside"]
	if contact or age == 11:
		print("Pass 02  ", last_window, "  resistant=", beetle.resistant, "  held=", beetle.held)
