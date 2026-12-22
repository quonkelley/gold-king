extends "res://game/prototypes/checkpoint_b/pass01.gd"
## Pass 02 keeps Pass 01 input and local pause. Assemble the two derived
## visual adapters here because Pass 01 constructs its own pair in _ready.

const Duel := preload("res://game/prototypes/checkpoint_b/pass02_encounter.gd")
const DuelKing := preload("res://game/prototypes/checkpoint_b/pass02_king.gd")
const RollVisual := preload("res://game/prototypes/checkpoint_b/pass02_king_visual.gd")
const EnemyVisual := preload("res://game/prototypes/checkpoint_b/pass02_beetle_visual.gd")
const Feedback := preload("res://game/prototypes/checkpoint_b/pass02_contact_feedback.gd")

enum Presentation { QUIET, DEVELOPER }
enum Treatment { EXISTING, COORDINATED }
enum Interruption { DISABLED, EARLY_ONLY }

@export_group("Pass 02 trial")
@export var presentation: Presentation = Presentation.QUIET
@export var feedback: Treatment = Treatment.COORDINATED
@export var interruption: Interruption = Interruption.EARLY_ONLY
@export_enum("Off:0", "3 ticks:3", "4 ticks:4", "5 ticks:5") var stop_ticks: int = 0
@export var roll_timing: RollVisual.Timing = RollVisual.Timing.REDISTRIBUTED
@export var focus_gesture: FocusMode = FocusMode.HOLD
@export_group("Coordinated cues")
@export var swing_audio: bool = true
@export var impact_audio: bool = true
@export var spark: bool = true
@export var recoil: bool = true
@export var hit_pose: bool = true
@export var flash: bool = true

var effects := Feedback.new()
var bug_visual := EnemyVisual.new()
@onready var duel: Duel = $P007


func _validate_property(property: Dictionary) -> void:
	# Only the trial controls select runtime settings in this inherited scene.
	if property.name in [&"relative_locomotion", &"contextual_evade", &"active_mobility",
			&"roll_playback_speed", &"focus_mode", &"hit_stop_ticks"]:
		property.usage = PROPERTY_USAGE_STORAGE


func _ready() -> void:
	profile_index = 0
	apply_profile(PROFILES[profile_index])
	actor.relative_travel = false
	actor.active_scale = 0.7
	actor.contextual = false
	focus_mode = focus_gesture
	hit_stop_ticks = stop_ticks
	var developer: bool = presentation == Presentation.DEVELOPER
	if developer:
		(actor as DuelKing).diagnostics = true
		(actor as DuelKing).sample_window.connect(duel.record_window)
	stock = not developer or bool(get_tree().root.get_meta(STOCK_META, true))
	duel.configure(developer)
	duel.beetle.early_interrupt = interruption == Interruption.EARLY_ONLY
	duel.beetle.coordinated = feedback == Treatment.COORDINATED
	var visual := RollVisual.new()
	visual.timing = roll_timing
	visual.roll_speed = 0.8
	visual.asset_root = king_asset_root
	visual.name = "Pass02KingVisual"
	king_visual = visual
	actor.add_child(visual)
	bug_visual.name = "Pass02BeetleVisual"
	bug_visual.flash = flash
	bug_visual.pose = hit_pose
	bug_visual.recoil = recoil
	beetle_visual = bug_visual
	duel.beetle.add_child(bug_visual)
	visual.set_stock_visible(stock)
	bug_visual.set_stock_visible(stock)
	add_child(effects)
	if duel.beetle.coordinated and swing_audio:
		(actor as DuelKing).swing_active.connect(effects.play_swing)
	duel.confirmed.connect(_confirmed)
	duel.ended.connect(_end_pause)
	Input.joy_connection_changed.connect(_on_pad_changed)
	get_window().focus_exited.connect(_reset_input)
	_label.visible = developer
	_label.offset_bottom = -58
	_label.add_theme_font_size_override("font_size", 15)


func _end_pause() -> void:
	_stop_left = 0


func _confirmed(terminal: bool) -> void:
	var enemy := duel.beetle
	if enemy.coordinated:
		var side: Vector3 = enemy.global_position.direction_to(actor.global_position)
		effects.contact(enemy.global_position + side * 0.38 + Vector3.UP * 0.6,
			actor.attack_dir, impact_audio, spark)
		bug_visual.direction = actor.attack_dir
		bug_visual.hit_age = 0
	else:
		duel.original_hit()
	if not terminal:
		_on_contact(enemy)


func _unhandled_input(event: InputEvent) -> void:
	if presentation == Presentation.DEVELOPER and event is InputEventKey \
			and (event as InputEventKey).physical_keycode == PRESENTATION_KEY:
		super(event)


func _physics_process(delta: float) -> void:
	super(delta)
	if not _frozen and bug_visual.hit_age < 6:
		bug_visual.hit_age += 1
		effects.advance(bug_visual.hit_age)


func _process(_delta: float) -> void:
	if presentation == Presentation.DEVELOPER:
		_label.text = "Pass 02    Existing    Normal    Active 70%%    Simple    %s    F7 art\n%s    %s    Stop %d ticks    %s    %s" % [
			FocusMode.keys()[focus_mode], Treatment.keys()[feedback], Interruption.keys()[interruption],
			hit_stop_ticks, RollVisual.Timing.keys()[roll_timing], "stock" if stock and king_visual.active else "placeholder"]
