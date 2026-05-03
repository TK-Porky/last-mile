extends Node
class_name State

# Target character body
var target: CharacterBody3D
var player: Player

# State machine
var state_machine: StateMachine

# Setup the state with target and state machine
func setup(trg: CharacterBody3D, sm: StateMachine) -> void:
	if trg is Player:
		player = trg
	else:
		target = trg
	state_machine = sm

# Enter the state
func enter() -> void:
	pass

# Exit the state
func exit() -> void:
	pass

# Update the state
func update(_delta: float) -> void:
	pass

# Physics update the state
func physics_update(_delta: float) -> void:
	pass
