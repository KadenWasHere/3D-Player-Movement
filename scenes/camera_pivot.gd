extends Node3D

@export_range(0.0, 1.0) var mouse_sens: float = 0.01
@export_range(1.0, 50.0) var camera_damping: = 30
@export var skin: Node3D

var max_rot: float = deg_to_rad(60)
var min_rot: float = deg_to_rad(-30)

var _target_rot: Vector2
var _curr_rot: Vector2

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	

func _unhandled_input(event: InputEvent) -> void:
	var is_camera_motion := (
		event is InputEventMouseMotion and 
		Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED
	)
	
	if is_camera_motion:
		_target_rot -= event.screen_relative * mouse_sens
		_target_rot.y = clamp(_target_rot.y, min_rot, max_rot)

func _process(delta: float) -> void:
	var weight := 1.0 - exp(-camera_damping * delta)
	_curr_rot = _curr_rot.lerp(_target_rot, weight)
	
	transform.basis = Basis()
	rotate_object_local(Vector3.UP, _curr_rot.x)
	rotate_object_local(Vector3.RIGHT, _curr_rot.y)
