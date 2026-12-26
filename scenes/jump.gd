extends State

@export var air_state: State

func enter() -> void:
	pass

func physics_update(delta: float):
	player.jump(delta)
	transitioned.emit(self, air_state.name)
