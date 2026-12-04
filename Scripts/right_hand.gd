extends Node3D

@export var speed: float = 50.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	if Input.is_key_pressed(KEY_E):
		rotation_degrees.z += speed * delta

	if Input.is_key_pressed(KEY_D):
		rotation_degrees.z -= speed * delta
	
	rotation_degrees.z = clamp(rotation_degrees.z, -45.0, 45.0)
