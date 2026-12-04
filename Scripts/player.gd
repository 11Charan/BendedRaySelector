extends CharacterBody3D

var direction = Vector3.ZERO

@export var dampening : float = 0.1
@export var speed : float = 2
@export var box: Node3D

var ray_start : Vector3
var ray_end : Vector3
var ray_direction : Vector3
var ray_distance: float





func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("ui_up"):
		direction += Vector3.FORWARD
	elif Input.is_action_pressed("ui_down"):
		direction += Vector3.BACK
	elif Input.is_action_pressed("ui_left"):
		direction += Vector3.LEFT
	elif Input.is_action_pressed("ui_right"):
		direction += Vector3.RIGHT

	velocity = direction * speed
	direction *= (1 - dampening)
	
	move_and_slide()

func _process(delta):
	#ray_start =  global_position
	#ray_end = box.global_position
	#
	#ray_distance = (ray_start - ray_end).length()
	#ray_direction = ray_distance.normalized()
	
	var distance = global_position.distance_to(box.global_position)
	
