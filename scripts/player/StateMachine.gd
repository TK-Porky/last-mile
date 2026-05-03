extends Node
class_name StateMachine

# Initial state of the state machine
@export var initial_state: State

# Current state of the state machine
var current_state: State

# Target character body
var target: CharacterBody3D

# Initialize the state machine
func init(p: Player) -> void:
	target = p
	for child in get_children():
		if child is State:
			child.setup(target, self)
	
	current_state = initial_state
	current_state.enter()

# Transition to a new state
func transition_to(new_state: State) -> void:
	if new_state == current_state:
		return
	current_state.exit()
	current_state = new_state
	current_state.enter()

# Update the state machine
func update(_delta: float) -> void:
	current_state.update(_delta)

# Physics update for the state machine
func physics_update(_delta: float) -> void:
	current_state.physics_update(_delta)
