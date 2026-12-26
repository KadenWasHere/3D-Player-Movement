extends State

@export var idle_state: State

func enter() -> void:
	pass

func physics_update(delta: float):
	player.apply_gravity(delta)

func update(delta:float) -> void:
	if player.is_on_floor():
		transitioned.emit(self, idle_state.name)
