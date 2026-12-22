extends "res://game/prototypes/checkpoint_b/pass01_king.gd"

signal swing_active
signal sample_window(age: int, distance: float, contact: bool)
var diagnostics: bool


func _advance_actions() -> void:
	var preparing: bool = attack_phase == AttackPhase.WINDUP
	super()
	if preparing and attack_phase == AttackPhase.ACTIVE:
		swing_active.emit()


func _resolve_sword_hits() -> void:
	var previous: int = sword_hits
	super()
	if diagnostics and (sword_hits > previous or sword_hits == _swing_start_hits):
		sample_window.emit(attack_age, ground_distance_to(opponent), sword_hits > previous)
