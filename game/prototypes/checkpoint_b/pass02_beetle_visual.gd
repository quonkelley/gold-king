extends "res://game/prototypes/e1/e1_beetle_visual.gd"

const Beetle := preload("res://game/prototypes/checkpoint_b/pass02_enemy.gd")

var flash: bool
var pose: bool
var recoil: bool
var hit_age: int = 6
var direction: Vector3
var _death_elapsed: float
var _origin: Vector3


func _ready() -> void:
	# Pass 02.1 moves the body and sector together. Do not add E1's visual lunge.
	lunge_distance = 0.0
	_origin = (get_parent().get_node("Visual") as Sprite3D).position
	super()


func _on_hit_taken() -> void:
	if not (_enemy as Beetle).coordinated:
		super()


func _physics_process(_delta: float) -> void:
	# Latch the post-enemy pose even if the next physics step freezes before a render.
	if hit_age == 0 and is_processing():
		_update_visual(0.0)


func _update_visual(delta: float) -> void:
	var e := _enemy as Beetle
	if e.coordinated and e.is_alive():
		_placeholder.modulate = e._rest_color()
	_placeholder.scale.y = 1.0
	super(delta)
	if not e.is_alive():
		_show(current_dir, Anim.DEATH, _timed_frame(DEATH_MS, _death_elapsed, false))
		_death_elapsed += delta
		_placeholder.position = _origin
		return
	if e.interrupted:
		_show(current_dir, Anim.HURT, 1 if e.state_time < 0.10 else 2)
	if not e.coordinated:
		return
	var threat: bool = e.state in [Beetle.State.WINDUP, Beetle.State.STRIKE]
	var accent: bool = pose and hit_age < 5 and not e.interrupted
	if accent and not threat and e.state != Beetle.State.RECOVERY:
		_show(current_dir, Anim.HURT, 0)
	# Compress in place on a live threat. Never replace its active or locked pose.
	var compression: float = 0.93 if accent else 1.0
	_sprite.scale.y *= compression
	_placeholder.scale.y = compression
	var offset: Vector3 = direction * (0.06 * (1.0 - hit_age / 6.0)) if recoil else Vector3.ZERO
	_sprite.position += offset
	_placeholder.position = _origin + offset
	if flash and hit_age < 4:
		_placeholder.modulate = Color(1.6, 0.77, 0.42) if threat else Color(1.8, 1.45, 0.85)
		_sprite.modulate *= _placeholder.modulate
