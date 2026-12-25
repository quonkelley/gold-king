extends Node3D
## Local mono PCM and one reusable burst. No external assets or shared RNG.

const RATE: int = 22050
var swing := AudioStreamPlayer.new()
var impact := AudioStreamPlayer.new()
var burst := MeshInstance3D.new()
var swings: int
var impacts: int
var sparks: int


func _ready() -> void:
	swing.stream = _sound(false)
	impact.stream = _sound(true)
	add_child(swing)
	add_child(impact)
	var mesh := ImmediateMesh.new()
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.vertex_color_use_as_albedo = true
	material.no_depth_test = true
	mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, material)
	for i in 5:
		var angle: float = (i - 2) * 0.71
		var ray := Vector3(cos(angle), sin(angle), 0.0)
		var width := Vector3(-ray.y, ray.x, 0.0) * 0.036
		mesh.surface_set_color(Color(1.0, 0.93, 0.67))
		mesh.surface_add_vertex(ray * 0.045 + width)
		mesh.surface_add_vertex(ray * 0.045 - width)
		mesh.surface_set_color(Color(1.0, 0.45, 0.12))
		mesh.surface_add_vertex(ray * (0.43 if i % 2 == 0 else 0.29))
	mesh.surface_end()
	burst.mesh = mesh
	burst.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	burst.visible = false
	add_child(burst)


func play_swing() -> void:
	swings += 1
	swing.play()


func contact(at: Vector3, direction: Vector3, sound: bool, spark: bool) -> void:
	if sound:
		impacts += 1
		impact.play()
	if spark:
		sparks += 1
		burst.global_position = at
		# Project onto the screen so a hit along camera depth still has five visible rays.
		var view: Basis = get_viewport().get_camera_3d().global_basis
		burst.global_basis = view * Basis(Vector3.BACK, atan2(direction.dot(view.y), direction.dot(view.x)))
		burst.visible = true
		advance(0)


func advance(age: int) -> void:
	if burst.visible:
		burst.visible = age < 6
		burst.scale = Vector3.ONE * (1.0 - 0.13 * age)


func _sound(hit: bool) -> AudioStreamWAV:
	var rng := RandomNumberGenerator.new()
	rng.seed = 721 if hit else 399
	var samples: int = roundi(RATE * (0.088 if hit else 0.118))
	var data := PackedByteArray()
	data.resize(samples * 2)
	var filtered: float = 0.0
	for i in samples:
		var t: float = float(i) / RATE
		var u: float = float(i) / samples
		var noise: float = rng.randf_range(-1.0, 1.0)
		filtered = lerpf(filtered, noise, 0.10 + 0.35 * (1.0 - u))
		var wave: float = filtered * 0.45 * pow(sin(PI * u), 2)
		if hit:
			wave = 0.48 * sin(TAU * (210.0 - 80.0 * u) * t) * exp(-6.0 * u) \
				+ 0.43 * noise * exp(-17.0 * u) + 0.14 * sin(TAU * 1460.0 * t) * exp(-8.0 * u)
		data.encode_s16(i * 2, roundi(clampf(wave, -1.0, 1.0) * 30000.0))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = RATE
	stream.data = data
	return stream
