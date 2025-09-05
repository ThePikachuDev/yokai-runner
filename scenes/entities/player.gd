extends CharacterBody3D

@export var jump_height : float = 10.25
@export var jump_time_to_peak : float = 0.4
@export var jump_time_to_descent : float = 0.3

@onready var jump_velocity : float = ((2.0 * jump_height) / jump_time_to_peak) * -1.0
@onready var jump_gravity : float = ((-2.0 * jump_height) / (jump_time_to_peak * jump_time_to_peak)) * -1.0
@onready var fall_gravity : float = ((-2.0 * jump_height) / (jump_time_to_descent * jump_time_to_descent)) * -1.0

@onready var skin = $GoddetteSkin


@export var base_speed := 105.0
@export var run_speed := 205.0


@onready var camera = $Camera/Camera3D
var input_movement := Vector2.ZERO

func _physics_process(delta: float) -> void:
	move_logic(delta)	
	ability_logic()
	
	jump_logic(delta)
	
	move_and_slide()

func move_logic(delta) -> void:
	input_movement = Input.get_vector("left","right", "forward", "backward").rotated(-camera.global_rotation.y)
	var vel_2d = Vector2(velocity.x, velocity.z)
	var is_running:bool = Input.is_action_pressed("sprint")
		
	if input_movement != Vector2.ZERO:
		var speed = run_speed if is_running else base_speed
		vel_2d += input_movement * speed * delta
		vel_2d = vel_2d.limit_length(speed)
		velocity.x = vel_2d.x
		velocity.z = vel_2d.y
		skin.set_move_state("Running_A")
		var target_angle = -input_movement.angle() + PI/2
		skin.rotation.y = rotate_toward(skin.rotation.y, target_angle, 6.0 * delta)

	else:
		vel_2d = vel_2d.move_toward(Vector2.ZERO, base_speed * delta * 4.0)
		velocity.x = vel_2d.x
		velocity.z = vel_2d.y
		skin.set_move_state("Idle")

func jump_logic(delta) -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_velocity
	
	if not is_on_floor():
		skin.set_move_state("Jump_Idle")

	
	var gravity = jump_gravity if velocity.y > 0.0 else fall_gravity
	
	velocity.y -= gravity * delta


func ability_logic():
	if Input.is_action_just_pressed("ability"):
		skin.attack()
