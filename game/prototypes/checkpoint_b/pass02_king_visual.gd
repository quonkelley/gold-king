extends "res://game/prototypes/checkpoint_b/pass01_king_visual.gd"

enum Timing { CONTROL, REDISTRIBUTED, SLOW_CENTER }

# 1-2 compress, 3-9 turn, 10 catches the landing, 11-12 settle.
# The slow trial uses six central frame advances in nine ticks (~0.62x).
const WEIGHTED := [1, 2, 2, 3, 4, 5, 6, 7, 8, 9, 10, 10, 11, 12]
const SLOW := [1, 3, 3, 4, 5, 5, 6, 7, 7, 8, 9, 9, 10, 11, 12]

var timing: Timing


func _update_visual(delta: float) -> void:
	var k := _king as PassKing
	var rolling: bool = k.dodging and k.step_kind in [PassKing.Step.DODGE, PassKing.Step.ROLL]
	# Pressing into a wall still ends the tail even when slide velocity is zero.
	if not rolling and (k.dodging or not k._input.is_zero_approx() or k.is_defeated \
			or not k.velocity.is_zero_approx() or k.attack_phase != CombatKing.AttackPhase.IDLE or _hurt_left > 0.0):
		_roll_start = -1
	if timing == Timing.CONTROL:
		super(delta)
		return
	if rolling and not k.is_defeated:
		_roll_start = k.input_tick - k.evade_age
	if _roll_start >= 0:
		var age: int = k.input_tick - _roll_start
		var frames: Array = WEIGHTED if timing == Timing.REDISTRIBUTED else SLOW
		if age < frames.size():
			_walking = false
			_cycle_time += delta
			_hurt_left = maxf(_hurt_left - delta, 0.0)
			_show("roll", _index_of(k.dodge_dir), frames[age])
			_sprite.modulate = _placeholder.modulate
			return
		_roll_start = -1
	super(delta)
