## The State class is utalized as a general template for a state which the state_machine manages
extends Node
class_name State
## transitioned is used to tell a state to transition to another state
signal transitioned

@onready var player: MovementModule = owner

## When a state is entered the following method is run
func enter():
	pass

## When a state is exited the following method is run
func exit():
	pass
	
## Any update not involving physics should go through this
func update(_delta: float):
	pass

## Any physics related updates should run through this
func physics_update(delta: float):
	pass
