extends CharacterBody3D
class_name MovementModule


const GRAVITY: float = 9.8

@onready var camera: Camera3D = $CameraRig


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
	direction = (transform.basis * Vector3(direction_2D.y, 0, -direction_2D.x)).normalized()
