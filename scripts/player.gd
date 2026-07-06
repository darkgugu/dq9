extends CharacterBody3D

@export var speed := 5.0
@export var camera: Node3D
@onready var anim = $character/AnimationPlayer


func _physics_process(delta):
	
	var input_dir = Vector3.ZERO
	if Input.is_action_pressed("move_forward"):
		input_dir.z += 1
	if Input.is_action_pressed("move_back"):
		input_dir.z -= 1
	if Input.is_action_pressed("move_left"):
		input_dir.x -= 1
	if Input.is_action_pressed("move_right"):
		input_dir.x += 1
	input_dir = input_dir.normalized()
	var cam_basis = camera.global_transform.basis
	var forward = -cam_basis.z
	var right = cam_basis.x
	var move_dir = (forward * input_dir.z + right * input_dir.x)
	move_dir.y = 0
	move_dir = move_dir.normalized()
	if move_dir.length() > 0:
		if anim.current_animation != "run":
			anim.play("run", 0.3)
	else:
		if anim.current_animation != "standing":
			anim.play("standing", 0.3)
	velocity.x = move_dir.x * speed
	velocity.z = move_dir.z * speed
	if move_dir.length() > 0:
		var target_angle = atan2(-move_dir.x, -move_dir.z)
		rotation.y = lerp_angle(rotation.y, target_angle, 10 * delta)
			
	# On met à jour le texte de l'UI avec les vraies variables globales
	$CanvasLayer/StatistiquesLabel.text = "Héros - Nv. " + str(PlayerData.niveau) + "\nPV: " + str(PlayerData.pv_actuels) + " / " + str(PlayerData.pv_max) + "\nPM: " + str(PlayerData.pm_actuels) + " / " + str(PlayerData.pm_max)
		
	move_and_slide()
