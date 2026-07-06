extends Node3D

@export var target: Node3D
@export var rotation_speed := 1.5

func _process(delta):
	if target:
		global_position = target.global_position

	# rotation manuelle (A / E ou Q / D selon ton choix)
	if Input.is_action_pressed("camera_left"):
		rotate_y(rotation_speed * delta)

	if Input.is_action_pressed("camera_right"):
		rotate_y(-rotation_speed * delta)
