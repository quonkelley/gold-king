extends Node3D
## E1-A2 presentation adapter for the P007 King. Child of the King.
## Read-only: every frame it reads the King's state (facing, attack phase and time, dodge,
## velocity, health signals) and picks a frame of the local RGS_Dev art. It never writes King state,
## so gameplay stays authoritative and visual playback can never change timing or hits.
## The art is local-only (assets_local/README.md). Without it the adapter stays inactive and the
## P007 placeholder remains visible. Temporary E1 presentation, not an animation system.

const CombatKing := preload("res://game/prototypes/p007/combat_king.gd")

## Index = P007 facing_index (0 right, then clockwise on screen: down-right, down, ...).
const DIR_NAMES: Array[String] = ["right", "downRight", "down", "downLeft", "left", "upLeft", "up", "upRight"]
## folder, file stem, frames per direction.
const CLIPS: Dictionary = {
	"idle": ["Idle Sword And Shield", "1HandWeaponIdle", 6],
	"walk": ["Walk Sword And Shield", "1HandWeaponWalk", 6],
	"attack": ["Attack Sword And Shield", "1HandWeaponAttack", 9],
	"roll": ["Roll Forward Sword And Shield", "RollForward", 13],
	"hurt": ["Damage Weapon And Shield", "1HandWeaponDamageLight", 9],
	"death": ["Death", "Death", 11],
}
## The figure occupies a small part of each 1024x1024 source frame; crop then halve it.
const CROP: Rect2i = Rect2i(290, 300, 400, 400)
const CROP_SIZE: int = 200
## Feet sit this many cropped pixels below the crop centre (78 source px / 2).
const FEET_BELOW_CENTER: float = 39.0
## Attack frames used per phase (frame 0 is the ready pose before the swing).
const WINDUP_FRAMES: Vector2i = Vector2i(1, 3)
const ACTIVE_FRAMES: Vector2i = Vector2i(4, 5)
const RECOVERY_FRAMES: Vector2i = Vector2i(6, 8)

@export var asset_root: String = "res://assets_local/rgs_dev/Character/"
## World metres per cropped pixel. 0.0206 gives a figure of about 1.2 m.
@export var sprite_pixel_size: float = 0.0206
@export var idle_fps: float = 8.0
## Walk cycle rate at the King's full move speed; scaled by actual speed.
@export var walk_fps_at_full_speed: float = 12.0
## Below this ground speed (m/s) the King shows idle.
@export var walk_speed_threshold: float = 0.3
## While moving against the facing direction (focused retreat), play the walk backwards.
## Candidate mitigation for the missing backward clip; visual only.
@export var reverse_walk_when_retreating: bool = true
@export var hurt_duration: float = 0.3
@export var death_fps: float = 12.0

## Exposed for the E1 check and debugging.
var active: bool = false
var current_clip: String = ""
var current_frame: int = 0
var current_dir: int = 0

var _king: CombatKing
var _placeholder: Sprite3D
var _sprite: Sprite3D
## asset_root -> decoded frames. Kept for the editor/game session so Retry and F7 (which reload the
## scene) reuse the textures instead of decoding all 432 source PNGs again. Memory only; nothing
## is written to disk. A failed load is not cached, so installing the art and retrying works.
static var _session_cache: Dictionary = {}

## "clip/dir" -> Array[Texture2D]
var _frames: Dictionary = {}
var _cycle_time: float = 0.0
var _hurt_left: float = 0.0
var _death_time: float = -1.0
var _show_stock: bool = true


func _ready() -> void:
	_king = get_parent() as CombatKing
	if _king == null:
		push_warning("E1 King visual must be a child of the P007 King.")
		return
	_placeholder = _king.get_node("Visual") as Sprite3D
	if not _load_frames():
		return
	_sprite = Sprite3D.new()
	_sprite.name = "StockSprite"
	_sprite.pixel_size = sprite_pixel_size
	_sprite.billboard = BaseMaterial3D.BILLBOARD_FIXED_Y
	_sprite.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_sprite.position.y = FEET_BELOW_CENTER * sprite_pixel_size
	add_child(_sprite)
	_king.damaged.connect(_on_damaged)
	_king.defeated.connect(_on_defeated)
	active = true
	set_stock_visible(_show_stock)
	_update_visual(0.0)


## Shows the stock art (when loaded) or the P007 placeholder. Never affects gameplay.
func set_stock_visible(on: bool) -> void:
	_show_stock = on
	if not active:
		return
	_sprite.visible = on
	_placeholder.visible = not on


func _process(delta: float) -> void:
	if active:
		_update_visual(delta)


func _load_frames() -> bool:
	if _session_cache.has(asset_root):
		_frames = _session_cache[asset_root]
		return true
	if not _decode_frames():
		_frames = {}
		return false
	_session_cache[asset_root] = _frames
	return true


func _decode_frames() -> bool:
	var probe: String = ProjectSettings.globalize_path(asset_root + "Attack Sword And Shield/down_1HandWeaponAttack_00.png")
	if not FileAccess.file_exists(probe):
		return false
	for clip: String in CLIPS:
		var spec: Array = CLIPS[clip]
		for dir_name in DIR_NAMES:
			var list: Array[Texture2D] = []
			for i in int(spec[2]):
				var path: String = ProjectSettings.globalize_path("%s%s/%s_%s_%02d.png" % [asset_root, spec[0], dir_name, spec[1], i])
				var img: Image = Image.load_from_file(path)
				if img == null or img.is_empty():
					push_warning("E1: missing frame %s; using placeholders." % path)
					return false
				img = img.get_region(CROP)
				img.resize(CROP_SIZE, CROP_SIZE, Image.INTERPOLATE_BILINEAR)
				list.append(ImageTexture.create_from_image(img))
			_frames["%s/%d" % [clip, DIR_NAMES.find(dir_name)]] = list
	return true


func _on_damaged() -> void:
	if not _king.is_defeated:
		_hurt_left = hurt_duration


func _on_defeated() -> void:
	_death_time = 0.0


## Priority mirrors what gameplay is doing: defeat > dodge > attack > hurt > walk > idle.
func _update_visual(delta: float) -> void:
	_cycle_time += delta
	_hurt_left = maxf(_hurt_left - delta, 0.0)
	var k: CombatKing = _king
	if _death_time >= 0.0:
		_death_time += delta
		_show("death", k.facing_index, mini(int(_death_time * death_fps), 10))
	elif k.dodging:
		var t: float = clampf(k.dodge_elapsed / k.dodge_duration, 0.0, 0.999)
		_show("roll", _index_of(k.dodge_dir), int(t * 13.0))
	elif k.attack_phase != CombatKing.AttackPhase.IDLE:
		_show("attack", _index_of(k.attack_dir), _attack_frame(k))
	elif _hurt_left > 0.0:
		var h: float = 1.0 - _hurt_left / hurt_duration
		_show("hurt", k.facing_index, mini(int(h * 9.0), 8))
	else:
		var flat: Vector2 = Vector2(k.velocity.x, k.velocity.z)
		var speed: float = flat.length()
		if speed > walk_speed_threshold:
			var frame: int = int(_cycle_time * walk_fps_at_full_speed * speed / k.move_speed) % 6
			if reverse_walk_when_retreating and flat.normalized().dot(Vector2(k.facing_dir.x, k.facing_dir.z)) < -0.3:
				frame = 5 - frame
			_show("walk", k.facing_index, frame)
		else:
			_show("idle", k.facing_index, int(_cycle_time * idle_fps) % 6)
	# The King's own hurt, dodge, invulnerability and defeat tints are applied to the placeholder;
	# mirror them so stock and placeholder carry the same state cues.
	_sprite.modulate = _placeholder.modulate


## Maps P007's actual phase time onto the clip, so the drawn pose always matches the phase.
static func _attack_frame(k: CombatKing) -> int:
	var e: float = k.attack_elapsed
	match k.attack_phase:
		CombatKing.AttackPhase.WINDUP:
			return _span(WINDUP_FRAMES, e / k.sword_windup)
		CombatKing.AttackPhase.ACTIVE:
			return _span(ACTIVE_FRAMES, (e - k.sword_windup) / k.sword_active)
		_:
			return _span(RECOVERY_FRAMES, (e - k.sword_windup - k.sword_active) / k.sword_recovery)


static func _span(frames: Vector2i, fraction: float) -> int:
	var count: int = frames.y - frames.x + 1
	return frames.x + mini(int(clampf(fraction, 0.0, 0.999) * float(count)), count - 1)


static func _index_of(dir: Vector3) -> int:
	return CombatKing.snap_index(Vector2(dir.x, dir.z))


func _show(clip: String, dir_index: int, frame: int) -> void:
	current_clip = clip
	current_dir = dir_index
	current_frame = frame
	_sprite.texture = (_frames["%s/%d" % [clip, dir_index]] as Array)[frame]
