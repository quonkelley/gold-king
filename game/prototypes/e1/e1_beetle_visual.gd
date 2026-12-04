extends Node3D
## E1-A2 presentation adapter for the P007 Training Enemy, drawn as the CC0 Cole Foster stag beetle.
## Child of the enemy. Read-only: it reads state, state_time, committed, strike_dir and velocity,
## and never writes enemy state. The floor telegraph stays the truthful direction and timing cue.
## The beetle has 4 drawn directions, so diagonal strikes show the nearest cardinal view.
## Optional visual-only cues (rear-up, tint pulse, lunge) move or tint the sprite only; the
## enemy's position, collision and strike area are untouched. Temporary E1 presentation.

const TrainingEnemy := preload("res://game/prototypes/p007/training_enemy.gd")
const SHEET: Texture2D = preload("res://game/prototypes/e1/beetle/stag_beetle_verdigris.png")

const CELL: int = 64
## Sheet rows are direction * 5 + animation.
enum Dir { DOWN, LEFT, RIGHT, UP }
enum Anim { IDLE, WALK, ATTACK, HURT, DEATH }
## Per-frame durations in ms, from the pack's atlas.json.
const IDLE_MS: Array[int] = [260, 170, 240, 180]
const WALK_MS: Array[int] = [110, 90, 120, 110, 90, 120]
const HURT_MS: Array[int] = [80, 120, 150]
const DEATH_MS: Array[int] = [80, 120, 110, 110, 130, 170, 1000]
## Attack frames: 0 ready, 1 anticipation, 2 strike, 3 impact hold, 4-5 settle.
const STRIKE_FRAME_SECONDS: float = 0.07
const RECOVERY_SETTLE_SECONDS: float = 0.11
## Anchor (32, 60) in the 64 px cell: feet are 28 px below the cell centre.
const FEET_BELOW_CENTER: float = 28.0

@export var sprite_pixel_size: float = 0.025
@export_group("Visual-only cues")
@export var cues_enabled: bool = true
## Sprite rises and stretches slightly once the strike direction is committed.
@export var rear_up_height: float = 0.08
@export var rear_up_stretch: float = 0.08
## Tint pulse through the committed part of the windup.
@export var warning_tint: Color = Color(1.0, 0.7, 0.55)
@export var warning_pulse_hz: float = 6.0
## Sprite lunges this far along the strike direction and back during the strike (visual only).
@export var lunge_distance: float = 0.25

var active: bool = false
var current_anim: int = Anim.IDLE
var current_frame: int = 0
var current_dir: int = Dir.DOWN

var _enemy: TrainingEnemy
var _placeholder: Sprite3D
var _sprite: Sprite3D
var _cycle_time: float = 0.0
var _hurt_time: float = -1.0
var _show_stock: bool = true


func _ready() -> void:
	_enemy = get_parent() as TrainingEnemy
	if _enemy == null:
		push_warning("E1 beetle visual must be a child of the P007 Training Enemy.")
		return
	_placeholder = _enemy.get_node("Visual") as Sprite3D
	_sprite = Sprite3D.new()
	_sprite.name = "StockSprite"
	_sprite.texture = SHEET
	_sprite.region_enabled = true
	_sprite.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	_sprite.pixel_size = sprite_pixel_size
	_sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	_sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_sprite)
	_enemy.hit_taken.connect(_on_hit_taken)
	active = true
	set_stock_visible(_show_stock)
	_update_visual(0.0)


func set_stock_visible(on: bool) -> void:
	_show_stock = on
	if not active:
		return
	_sprite.visible = on
	_placeholder.visible = not on


func _process(delta: float) -> void:
	if active:
		_update_visual(delta)


func _on_hit_taken() -> void:
	_hurt_time = 0.0


func _update_visual(delta: float) -> void:
	_cycle_time += delta
	if _hurt_time >= 0.0:
		_hurt_time += delta
	var e: TrainingEnemy = _enemy
	var t: float = e.state_time
	var offset: Vector3 = Vector3.ZERO
	var stretch: float = 1.0
	var tint: Color = Color.WHITE
	var dir: int = _cardinal(e.strike_dir)
	match e.state:
		TrainingEnemy.State.DEFEATED:
			_show(dir, Anim.DEATH, _timed_frame(DEATH_MS, t, false))
		TrainingEnemy.State.WINDUP:
			_show(dir, Anim.ATTACK, 1 if e.committed else 0)
			if cues_enabled and e.committed:
				offset.y = rear_up_height
				stretch = 1.0 + rear_up_stretch
				var pulse: float = 0.5 + 0.5 * sin(t * TAU * warning_pulse_hz)
				tint = Color.WHITE.lerp(warning_tint, pulse)
		TrainingEnemy.State.STRIKE:
			_show(dir, Anim.ATTACK, 2 if t < STRIKE_FRAME_SECONDS else 3)
			if cues_enabled:
				offset += e.strike_dir * lunge_distance * sin(PI * clampf(t / e.strike_time, 0.0, 1.0))
		TrainingEnemy.State.RECOVERY:
			# Hold the end of the attack (not idle) for the whole opening, so recovery reads apart from rest.
			_show(dir, Anim.ATTACK, 4 if t < RECOVERY_SETTLE_SECONDS else 5)
		_:
			if _hurt_time >= 0.0 and _hurt_time < _total(HURT_MS):
				_show(_facing_dir(e), Anim.HURT, _timed_frame(HURT_MS, _hurt_time, false))
			elif e.state == TrainingEnemy.State.APPROACH:
				_show(_facing_dir(e), Anim.WALK, _timed_frame(WALK_MS, _cycle_time, true))
			else:
				_show(_facing_dir(e), Anim.IDLE, _timed_frame(IDLE_MS, _cycle_time, true))
	_sprite.position = Vector3(0.0, FEET_BELOW_CENTER * sprite_pixel_size * stretch, 0.0) + offset
	_sprite.scale = Vector3(1.0, stretch, 1.0)
	# Mirror the enemy's own recovery dim, hit flash and defeat grey, then add the warning pulse.
	_sprite.modulate = _placeholder.modulate * tint


## Faces the King while idle, and the travel direction while approaching.
func _facing_dir(e: TrainingEnemy) -> int:
	var flat: Vector3 = Vector3(e.velocity.x, 0.0, e.velocity.z)
	if flat.length() > 0.05:
		return _cardinal(flat)
	if is_instance_valid(e.king):
		return _cardinal(e.king.global_position - e.global_position)
	return current_dir


static func _cardinal(d: Vector3) -> int:
	if absf(d.x) > absf(d.z):
		return Dir.RIGHT if d.x > 0.0 else Dir.LEFT
	return Dir.DOWN if d.z >= 0.0 else Dir.UP


static func _total(ms: Array[int]) -> float:
	var sum: int = 0
	for v in ms:
		sum += v
	return float(sum) / 1000.0


static func _timed_frame(ms: Array[int], time: float, loop: bool) -> int:
	var total: float = _total(ms)
	var t: float = fmod(time, total) if loop else minf(time, total)
	var acc: float = 0.0
	for i in ms.size():
		acc += float(ms[i]) / 1000.0
		if t < acc:
			return i
	return ms.size() - 1


func _show(dir: int, anim: int, frame: int) -> void:
	current_dir = dir
	current_anim = anim
	current_frame = frame
	_sprite.region_rect = Rect2(frame * CELL, (dir * 5 + anim) * CELL, CELL, CELL)
