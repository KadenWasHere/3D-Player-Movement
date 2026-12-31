extends CharacterBody3D
class_name MovementModule


const GRAVITY: float = 9.8

@onready var _camera: Camera3D = $CameraPivot/SpringArm3D/Camera3D


var direction: Vector3
@export var acceleration: float
@export var jump_velocity: float
@export var air_control: float
@export var friction: float
@export var speed: float

func acceleration_movement(delta: float, speed_multi: float = 1) -> void:
	var actual_speed = speed * speed_multi
	var target_velocity: Vector3 = direction * actual_speed
	
	velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * delta)
	
	move_and_slide()

func disable_movement(delta: float) -> void:
	velocity.x = move_toward(velocity.x, 0, friction * delta)
	velocity.z = move_toward(velocity.z, 0, friction * delta)
	
	move_and_slide()

func apply_gravity(delta: float) -> void:
	velocity.y -= GRAVITY * delta
	
	move_and_slide()

func jump(delta: float) -> void:
	velocity.y = jump_velocity * delta
	
	move_and_slide()

func _physics_process(delta: float) -> void:
	# controls
	var direction_2D: Vector2 = Input.get_vector("backward", "forward", "left", "right")
	
	var forward := _camera.global_basis.z
	var right := _camera.global_basis.x
	
	direction = direction_2D.y * right - direction_2D.x * forward 
	direction.y = 0.0
	direction = direction.normalized()
	
	
