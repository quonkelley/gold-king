extends Node3D
## E1 presentation comparison: the unchanged P007 Combat Foundation encounter with optional
## temporary stock art (RGS_Dev King, Cole Foster beetle) drawn by read-only visual adapters.
## F7 switches placeholder <-> stock and restarts the attempt, so one attempt never mixes
## conditions; the choice survives Retry. All P007 keys (F2 mode, F3 debug, F4 hold, R retry)
## and its result line work as before. Open this scene and use Run Current Scene (F6).
## Temporary E1 evaluation scaffolding; not a production presentation system.

const KingVisual := preload("res://game/prototypes/e1/e1_king_visual.gd")
const BeetleVisual := preload("res://game/prototypes/e1/e1_beetle_visual.gd")

const PRESENTATION_KEY: Key = KEY_F7
## Root-window metadata so the condition survives reload_current_scene() (Retry, F2, F7).
const STOCK_META: StringName = &"e1_presentation_stock"

var stock: bool = true
var king_visual: KingVisual
var beetle_visual: BeetleVisual

@onready var _p007: Node3D = $P007
@onready var _label: Label = $E1HUD/PresentationLabel


func _ready() -> void:
	stock = bool(get_tree().root.get_meta(STOCK_META, true))
	king_visual = KingVisual.new()
	king_visual.name = "E1KingVisual"
	_p007.get_node("King").add_child(king_visual)
	beetle_visual = BeetleVisual.new()
	beetle_visual.name = "E1BeetleVisual"
	_p007.get_node("TrainingEnemy").add_child(beetle_visual)
	king_visual.set_stock_visible(stock)
	beetle_visual.set_stock_visible(stock)
	_update_label()


func _unhandled_input(event: InputEvent) -> void:
	var key: InputEventKey = event as InputEventKey
	if key != null and key.pressed and not key.echo and key.physical_keycode == PRESENTATION_KEY:
		get_viewport().set_input_as_handled()
		get_tree().root.set_meta(STOCK_META, not stock)
		get_tree().reload_current_scene()


func _update_label() -> void:
	var text: String = "Presentation: %s    (F7: switch)" % ("STOCK" if stock else "PLACEHOLDER")
	if stock and not king_visual.active:
		text += "    King art not found: placeholder King (see assets_local/README.md)"
	_label.text = text
