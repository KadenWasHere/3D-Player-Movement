extends State

@export var move_state: State
@export var air_state: State
@export var jump_state: State

func enter() -> void:
	pass

func physics_update(delta: float):
	player.disable_movement(delta)

func update(_delta:float) -> void:
	var direction = Input.get_vector("backward", "forward", "left", "right")
	if not player.is_on_floor():
		transitioned.emit(self, air_state.name)
	elif Input.is_action_just_pressed("jump"):
		transitioned.emit(self, jump_state.name)
	elif direction:
		transitioned.emit(self, move_state.name)
