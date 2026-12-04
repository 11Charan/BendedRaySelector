extends Node3D

@export var left_hand: Node3D
@export var right_hand: Node3D
@export var target_box: Node3D

@export var max_curvature: float = 4.0
@export var max_rotation_angle: float = 60.0
@export var curve_segments: int = 30
@export var pointer_radius: float = 0.06

var curve_points: Array[Vector3] = []
var point_meshes: Array[MeshInstance3D] = []

enum Active{
	LEFT,
	RIGHT
}

var active_hand: Active = Active.RIGHT

func _ready():
	create_pointers()


func _process(delta):
	if Input.is_key_pressed(KEY_Q):
		active_hand = Active.LEFT
	if Input.is_key_pressed(KEY_A):
		active_hand = Active.LEFT
		
	if Input.is_key_pressed(KEY_E):
		active_hand = Active.RIGHT	
	if Input.is_key_pressed(KEY_D):
		active_hand = Active.RIGHT
	generate_pointer()
	draw_pointer()


func create_pointers():
	var material = StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = Color.CYAN

	for i in range(curve_segments):
		var dot := MeshInstance3D.new()
		var sphere := SphereMesh.new()

		sphere.radius = pointer_radius
		sphere.height = pointer_radius * 2.0

		dot.mesh = sphere
		dot.material_override = material

		add_child(dot)
		point_meshes.append(dot)

func generate_pointer():
	if active_hand == Active.RIGHT:
		var strength = clamp(right_hand.rotation_degrees.z / max_rotation_angle, -1.0, 1.0)
		create_curve(right_hand.global_position, target_box.global_position, -strength)

	else:
		var strength = clamp(left_hand.rotation_degrees.z / max_rotation_angle, -1.0, 1.0)
		create_curve(left_hand.global_position, target_box.global_position, -strength)


func create_curve(start_point: Vector3, end_point: Vector3, curvature_strength: float):
	var forward_dir = (end_point - start_point).normalized()

	var side_dir = forward_dir.cross(Vector3.UP).normalized()

	var mid_point = start_point.lerp(end_point, 0.5)

	var control_point = mid_point + side_dir * max_curvature * curvature_strength

	curve_points.clear()

	for i in range(curve_segments):
		var t = float(i) / float(curve_segments - 1)
		var point = quadratic_bezier(start_point, control_point, end_point, t)
		curve_points.append(point)


func draw_pointer():
	for i in range(curve_points.size()):
		point_meshes[i].global_position = curve_points[i]


func quadratic_bezier(p0: Vector3, p1: Vector3, p2: Vector3, t: float) -> Vector3:
	return pow(1.0 - t, 2.0) * p0 + 2.0 * (1.0 - t) * t * p1 + pow(t, 2.0) * p2
