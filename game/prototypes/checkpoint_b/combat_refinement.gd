extends Node3D
## Checkpoint B combat refinement scene (B1 — Movement & Directional Control).
## Contains the unchanged P007 encounter (scene, root script, enemy, HUD, Retry, F2 mode, F3 debug,
## F4 hold, result line). This scene only swaps the King's script for the B1 refinement King and adds:
## - the B1 King visual (E1 art and fallback, hysteresis display direction, accumulated walk phase)
##   and E1's unchanged beetle visual;
## - F7: stock art <-> placeholders (shares E1's setting), restarting the attempt;
## - F9: cycle the candidate movement profile, restarting the attempt.
## Both choices survive Retry. Open this scene and use Run Current Scene (F6).
## Temporary Checkpoint B scaffolding; profile values are comparison candidates, not final tuning.

const KingVisual := preload("res://game/prototypes/checkpoint_b/refinement_king_visual.gd")
const BeetleVisual := preload("res://game/prototypes/e1/e1_beetle_visual.gd")
const RefinementKing := preload("res://game/prototypes/checkpoint_b/refinement_king.gd")

const PRESENTATION_KEY: Key = KEY_F7
const PROFILE_KEY: Key = KEY_F9
## Root-window metadata so the choices survive reload_current_scene() (Retry, F2, F7, F9).
## The stock key is E1's own, so E1 and this scene share one presentation choice per session.
const STOCK_META: StringName = &"e1_presentation_stock"
const PROFILE_META: StringName = &"b1_movement_profile"

## Candidate movement profiles: speed m/s, acceleration and deceleration m/s^2. Existing is P001/P007.
const PROFILES: Array[Dictionary] = [
	{"name": "Existing", "speed": 5.0, "accel": 80.0, "decel": 120.0},
	{"name": "Balanced", "speed": 5.0, "accel": 45.0, "decel": 90.0},
	{"name": "Weighted", "speed": 5.0, "accel": 30.0, "decel": 70.0},
]

## Local King art location, passed to the King visual. Exported so the B1 check can point it at a
## missing folder and verify the placeholder fallback.
@export var king_asset_root: String = "res://assets_local/rgs_dev/Character/"

var stock: bool = true
var profile_index: int = 0
var king_visual: KingVisual
var beetle_visual: BeetleVisual

@onready var _p007: Node3D = $P007
@onready var king: RefinementKing = $P007/King
@onready var _label: Label = $B1HUD/RefinementLabel


func _ready() -> void:
	stock = bool(get_tree().root.get_meta(STOCK_META, true))
	profile_index = current_profile_index(get_tree())
	# Children are ready but no physics tick has run, so the first tick already uses the profile.
	apply_profile(PROFILES[profile_index])
	king_visual = KingVisual.new()
	king_visual.name = "B1KingVisual"
	king_visual.asset_root = king_asset_root
	king.add_child(king_visual)
	beetle_visual = BeetleVisual.new()
	beetle_visual.name = "E1BeetleVisual"
	_p007.get_node("TrainingEnemy").add_child(beetle_visual)
	king_visual.set_stock_visible(stock)
	beetle_visual.set_stock_visible(stock)


static func current_profile_index(tree: SceneTree) -> int:
	return clampi(int(tree.root.get_meta(PROFILE_META, 0)), 0, PROFILES.size() - 1)


func apply_profile(profile: Dictionary) -> void:
	king.move_speed = float(profile["speed"])
	king.acceleration = float(profile["accel"])
	king.deceleration = float(profile["decel"])


func _unhandled_input(event: InputEvent) -> void:
	var key: InputEventKey = event as InputEventKey
	if key == null or not key.pressed or key.echo:
		return
	if key.physical_keycode == PRESENTATION_KEY:
		get_viewport().set_input_as_handled()
		get_tree().root.set_meta(STOCK_META, not stock)
		get_tree().reload_current_scene()
	elif key.physical_keycode == PROFILE_KEY:
		get_viewport().set_input_as_handled()
		get_tree().root.set_meta(PROFILE_META, (profile_index + 1) % PROFILES.size())
		get_tree().reload_current_scene()


func _process(_delta: float) -> void:
	var p: Dictionary = PROFILES[profile_index]
	var lines: PackedStringArray = [
		"Profile: %s  (%.1f m/s, accel %.0f, decel %.0f)    F9: next profile" % [p["name"], p["speed"], p["accel"], p["decel"]],
		"Presentation: %s    F7: switch" % ("STOCK" if stock else "PLACEHOLDER"),
		"Facing: gameplay %.0f°  display %d  attack/cue %d    hysteresis %.0f°" % [
			rad_to_deg(Vector2(king.gameplay_facing.x, king.gameplay_facing.z).angle()),
			king.display_facing_index, king.facing_index, king.display_hysteresis_degrees],
	]
	if stock and not king_visual.active:
		lines.append("King art not found: placeholder King (see assets_local/README.md)")
	_label.text = "\n".join(lines)
