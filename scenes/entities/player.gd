extends CharacterBody3D

@export var base_speed := 15.0

@onready var camera = $Camera/Camera3D
var input_movement := Vector2.ZERO

func _physics_process(_delta: float) -> void:
	input_movement = Input.get_vector("left","right", "forward", "backward").rotated(-camera.global_rotation.y)
	velocity = Vector3(input_movement.x,0,input_movement.y) * base_speed
	move_and_slide()
