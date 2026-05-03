extends State
class_name IdleState

func enter() -> void:
	print("Entering Idle state")

func exit() -> void:
	print("Exiting Idle state")

func update(delta: float) -> void:
	if player.input.interact_pressed:
		player.try_interact()
	if player.input.flashlight_pressed:
		player.activate_flashlight()

func physics_update(delta: float) -> void:
	player.apply_gravity(delta)

	if player.input.move_direction.length() > 0.1:
		player.state_machine.transition_to(state_machine.get_node("Walking"))
