extends "res://game/prototypes/e1/e1_king_visual.gd"
## Checkpoint B1 King visual: the E1 adapter (same local art, session cache, missing-art fallback and
## attack/roll/hurt/death mapping) with two changes, both display only:
## - idle, walk, hurt and death use the King's hysteresis display direction, not P007's snapped facing;
##   attack and roll still show the actual committed attack/dodge direction.
## - the walk frame comes from an accumulated phase. E1 multiplied total elapsed time by the current
##   speed, so every speed change rescaled the whole history and jumped the frame.
## Read-only: never writes King state. Temporary Checkpoint B presentation, not an animation system.

const RefinementKing := preload("res://game/prototypes/checkpoint_b/refinement_king.gd")

## Walk frames advanced so far. Signed: reversed playback (focused retreat) runs it backwards, so a
## switch between forward and reversed continues from the current frame instead of mirroring it.
var walk_phase: float = 0.0
var _walking: bool = false


## Same priority as E1: defeat > dodge > attack > hurt > walk > idle.
func _update_visual(delta: float) -> void:
	_cycle_time += delta
	_hurt_left = maxf(_hurt_left - delta, 0.0)
	var k: RefinementKing = _king as RefinementKing
	var shown_dir: int = k.display_facing_index
	var walking_now: bool = false
	if _death_time >= 0.0:
		_death_time += delta
		_show("death", shown_dir, mini(int(_death_time * death_fps), 10))
	elif k.dodging:
		var t: float = clampf(k.dodge_elapsed / k.dodge_duration, 0.0, 0.999)
		_show("roll", _index_of(k.dodge_dir), int(t * 13.0))
	elif k.attack_phase != CombatKing.AttackPhase.IDLE:
		_show("attack", _index_of(k.attack_dir), _attack_frame(k))
	elif _hurt_left > 0.0:
		var h: float = 1.0 - _hurt_left / hurt_duration
		_show("hurt", shown_dir, mini(int(h * 9.0), 8))
	else:
		var flat: Vector2 = Vector2(k.velocity.x, k.velocity.z)
		var speed: float = flat.length()
		if speed > walk_speed_threshold:
			walking_now = true
			# Every walk (after idle, an attack, a dodge or a hurt) starts from its first frame.
			if not _walking:
				walk_phase = 0.0
			var step: float = delta * walk_fps_at_full_speed * speed / k.move_speed
			var shown: Vector3 = CombatKing.direction_for_index(shown_dir)
			if reverse_walk_when_retreating and flat.normalized().dot(Vector2(shown.x, shown.z)) < -0.3:
				step = -step
			walk_phase += step
			_show("walk", shown_dir, posmod(floori(walk_phase), 6))
		else:
			_show("idle", shown_dir, int(_cycle_time * idle_fps) % 6)
	_walking = walking_now
	_sprite.modulate = _placeholder.modulate
