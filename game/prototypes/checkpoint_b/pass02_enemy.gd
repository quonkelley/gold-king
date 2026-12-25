extends "res://game/prototypes/p007/training_enemy.gd"

const STEP_DISTANCE: float = 0.30
const STEP_TICKS: int = 6

var interrupted_recovery_ticks: int = 6
var early_interrupt: bool
var coordinated: bool
var resistant: bool
var interruptions: int
var interrupted: bool
var _contact_pending: bool
var _blocked: bool
var _preview: MeshInstance3D


func _ready() -> void:
	super()
	# Sweep the outer arc forward, not radially outward. The pale strip shows
	# the maximum additional footprint. The original sector remains the live test.
	var band := ImmediateMesh.new()
	band.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
	for i in 25:
		var angle: float = deg_to_rad(strike_arc_degrees * (i / 24.0 - 0.5))
		var edge := Vector3(cos(angle), 0.0, -sin(angle)) * strike_reach
		band.surface_add_vertex(edge)
		band.surface_add_vertex(edge + Vector3.RIGHT * STEP_DISTANCE)
	band.surface_end()
	_preview = MeshInstance3D.new()
	_preview.name = "StepPreview"
	_preview.mesh = band
	_preview.material_override = CombatSector.flat_material(Color(1.0, 0.77, 0.25, 0.38))
	_preview.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_preview.visible = false
	_telegraph.add_child(_preview)


func protected_tracking() -> bool:
	return resistant and state == State.WINDUP and not committed


func note_damage() -> void:
	# hit_taken fires before defeat and before this body's physics callback.
	# A developer-held hit must never become a delayed cancellation on release.
	_contact_pending = early_interrupt and is_alive() and not held and not resistant \
		and state == State.WINDUP and not committed


func _physics_process(delta: float) -> void:
	var contact: bool = _contact_pending
	_contact_pending = false
	if held or not is_alive():
		return
	if contact and state == State.WINDUP and not committed \
			and state_time + delta + TIME_EPSILON < commit_time:
		interruptions += 1
		resistant = true
		interrupted = true
		velocity = Vector3.ZERO
		_enter(State.RECOVERY)
		return
	if interrupted:
		state_time += delta
		if state_time + TIME_EPSILON >= float(interrupted_recovery_ticks) / Engine.physics_ticks_per_second:
			_enter(State.APPROACH)
		return
	super(delta)


func _enter(next: State) -> void:
	if next != State.RECOVERY:
		interrupted = false
	if next == State.STRIKE:
		resistant = false
		_blocked = false
	super(next)


func _resolve_strike(k: CombatKing) -> void:
	# The inherited loop calls once on entry (age zero) and once per live
	# strike tick, even after contact. Its outcome guard still owns damage.
	if not _blocked and roundi(state_time * Engine.physics_ticks_per_second) < STEP_TICKS:
		_step_forward()
	super(k)


func _step_forward() -> void:
	# Stop on the first obstruction. Never slide or save the remainder.
	_blocked = move_and_collide(strike_dir * (STEP_DISTANCE / STEP_TICKS), false, 0.0001) != null


func _show_state() -> void:
	super()
	_preview.visible = state == State.WINDUP and committed
	if protected_tracking():
		# Keep tracking the King. A cool wash distinguishes resistance from red lock.
		_telegraph_material.albedo_color = Color(0.48, 0.70, 1.0, 0.32)


func _flash(color: Color) -> void:
	# Coordinated treatment owns its own freeze-aware flash.
	if not coordinated:
		super(color)
