extends "res://game/prototypes/checkpoint_b/refinement_king_visual.gd"
## The temporary kit has no spot or backstep clip. Keep the feet stationary for
## spot and show a retreat facing away from travel instead of a forward roll.

const PassKing := preload("res://game/prototypes/checkpoint_b/pass01_king.gd")

var roll_speed: float = 1.0
var _roll_start: int = -1


func _update_visual(delta: float) -> void:
	var k := _king as PassKing
	var rolling: bool = k.dodging and k.step_kind in [PassKing.Step.DODGE, PassKing.Step.ROLL]
	if rolling:
		_roll_start = k.input_tick - k.evade_age
	# The slower clip may finish at rest. Any new pose takes priority
	# immediately, including a buffered attack on the first available tick.
	var finish_at_rest: bool = _roll_start >= 0 and not k.dodging and not k.is_defeated \
		and k.attack_phase == CombatKing.AttackPhase.IDLE and k.velocity.is_zero_approx() and _hurt_left <= 0.0
	if rolling or finish_at_rest:
		var elapsed: float = float(k.input_tick - _roll_start) / Engine.physics_ticks_per_second
		var progress: float = elapsed * roll_speed / k.dodge_duration
		if progress < 1.0:
			_walking = false
			_cycle_time += delta
			_hurt_left = maxf(_hurt_left - delta, 0.0)
			_show("roll", _index_of(k.dodge_dir), int(progress * 13.0))
			_sprite.modulate = _placeholder.modulate
			return
	_roll_start = -1
	if not k.dodging:
		super(delta)
		return
	_walking = false
	_hurt_left = maxf(_hurt_left - delta, 0.0)
	var facing: int = _index_of(-k.dodge_dir)
	if k.step_kind == PassKing.Step.SPOT:
		_show("idle", facing, 0)
	else:
		_show("walk", facing, 5 - mini(5, int(6.0 * k.dodge_elapsed / k.dodge_duration)))
	_sprite.modulate = _placeholder.modulate
