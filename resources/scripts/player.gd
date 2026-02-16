extends CharacterBody3D
class_name Player

@export var speed := 6.0
@export var jump_force := 12.0
@export var gravity := 28.0
@export var rotation_speed := 12.0

@onready var anim: AnimationPlayer = $AnimationPlayer

func _physics_process(delta):
	var input_dir = Vector3.ZERO

	# INPUT
	if Input.is_action_pressed("ui_right"):
		input_dir.x += 1
	if Input.is_action_pressed("ui_left"):
		input_dir.x -= 1
	if Input.is_action_pressed("ui_down"):
		input_dir.z += 1
	if Input.is_action_pressed("ui_up"):
		input_dir.z -= 1

	input_dir = input_dir.normalized()

	# MOVIMIENTO
	velocity.x = input_dir.x * speed
	velocity.z = input_dir.z * speed

	# ROTACIÓN CORRECTA
	if input_dir != Vector3.ZERO:
		var target_rotation = atan2(input_dir.x, input_dir.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, rotation_speed * delta)

	# SALTO + GRAVEDAD
	if is_on_floor():
		if Input.is_action_just_pressed("ui_accept"):
			velocity.y = jump_force
			_play_anim("Jump")
	else:
		velocity.y -= gravity * delta

	move_and_slide()

	# ANIMACIONES
	if not is_on_floor():
		_play_anim("Jump")
	elif input_dir != Vector3.ZERO:
		_play_anim("Run")
	else:
		_play_anim("Idle")


func _play_anim(name: String):
	if anim.current_animation != name:
		anim.play(name)
