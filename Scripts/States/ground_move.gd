extends State

@export var idle_state: State
@export var air_state: State
@export var jump_state: State
@export var sprint_multi: float

func enter() -> void:
	pass

func physics_update(delta: float):
	if Input.is_action_pressed("sprint"):
		player.acceleration_movement(delta, sprint_multi)
	else:
		player.acceleration_movement(delta)

func update(delta:float) -> void:
	var direction = Input.get_vector("backward", "forward", "left", "right")
	if not player.is_on_floor():
		transitioned.emit(self, air_state.name)
	elif Input.is_action_just_pressed("jump"):
		transitioned.emit(self, jump_state.name)
	elif not direction:
		transitioned.emit(self, idle_state.name)
