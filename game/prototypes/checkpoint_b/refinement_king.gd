extends "res://game/prototypes/p007/combat_king.gd"
## Checkpoint B1 King: the P007 King plus two presentation-side directions.
## - gameplay_facing: continuous ground direction. Follows intentional movement input, or the exact
##   bearing to the focused target. Observable for later increments; NO combat rule reads it in B1.
## - display_facing_index: 0..7 sprite direction derived from gameplay_facing with hysteresis, so the
##   sprite does not flicker near a 22.5 degree boundary. Display only.
## P007's snapped facing_index / facing_dir is unchanged and still drives the sword direction and hit
## geometry, the neutral dodge, the facing cue and focus behaviour (B1 compatibility boundary).
## Temporary Checkpoint B refinement code; every value is a candidate, not final design.

@export_group("B1 Display Facing")
## Extra angle beyond the 22.5 degree sector edge before the displayed sprite direction changes.
## 0 = plain nearest-of-eight. Initial test value 8; review range 5-12.
@export_range(0.0, 20.0) var display_hysteresis_degrees: float = 8.0

var gameplay_facing: Vector3 = direction_for_index(FACING_UP)
var display_facing_index: int = FACING_UP


func update_facing_from_input(input: Vector2) -> void:
	super(input)
	if input.length() >= facing_deadzone:
		_set_gameplay_facing(input)


func update_facing_toward_target() -> void:
	super()
	if not focused or not is_instance_valid(focus_target):
		return
	var to: Vector3 = focus_target.global_position - global_position
	var flat_to: Vector2 = Vector2(to.x, to.z)
	if flat_to.length() >= FOCUS_MIN_OFFSET:
		_set_gameplay_facing(flat_to)


func _set_gameplay_facing(ground: Vector2) -> void:
	var dir: Vector2 = ground.normalized()
	gameplay_facing = Vector3(dir.x, 0.0, dir.y)
	display_facing_index = hysteresis_index(display_facing_index, dir, display_hysteresis_degrees)


## Keeps `current` until `dir` is more than 22.5 + tolerance degrees from its centre, then snaps.
## angle_difference handles the 7 -> 0 wraparound. A change of 45 degrees or more always switches.
static func hysteresis_index(current: int, dir: Vector2, tolerance_degrees: float) -> int:
	var centre: float = float(current) * PI / 4.0
	if absf(angle_difference(centre, dir.angle())) > PI / 8.0 + deg_to_rad(tolerance_degrees):
		return snap_index(dir)
	return current
