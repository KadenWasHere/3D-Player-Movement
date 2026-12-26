extends Node

@export var init_state: State

var curr_state: State:
	set(new_value):
		curr_state = new_value
		print("Changed to ", curr_state.name)
var states: Dictionary= {}

## During initial start up stores the children State nodes as states. 
func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.transitioned.connect(on_child_trans)
	
	if init_state:
		init_state.enter()
		curr_state = init_state

func _process(delta: float) -> void:
	if curr_state:
		curr_state.update(delta)

func _physics_process(delta: float) -> void:
	if curr_state:
		curr_state.physics_update(delta)

## When transitioned signal is emitted, current state is exited and new state
## is entered
func on_child_trans(state: State, new_state_name: String) -> void:
	if state != curr_state:
		return
	
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		return
		
	if curr_state:
		curr_state.exit()
	
	new_state.enter()
	curr_state = new_state
