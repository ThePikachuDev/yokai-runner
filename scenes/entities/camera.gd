extends Node3D


@export var max_limit_x: float = -0.2
@export var min_limit_x: float = 0.8
@export var horizontal_acceleration := 2.0
@export var vertical_acceleration := 1.0
@export var mouse_input_scalling: float = 0.005

func _process(delta: float) -> void:
	var cam_dir = Input.get_vector("cam_left","cam_right","cam_up","cam_down")
	rotate_from_vector(cam_dir * delta * Vector2(horizontal_acceleration, vertical_acceleration) )

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_from_vector(event.relative * mouse_input_scalling)

func rotate_from_vector(v: Vector2):
	if v.length() == 0: return
	rotation.y -= v.x
	rotation.x += v.y
	rotation.x = clamp(rotation.x , -min_limit_x, max_limit_x)	
	
