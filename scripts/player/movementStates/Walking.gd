extends State
class_name WalkingState

func enter() -> void:
	print("Entering Walking state")

func exit() -> void:
	print("Exiting Walking state")

func update(_delta: float) -> void:
	if player.input.interact_pressed:
		player.try_interact()
	if player.input.flashlight_pressed:
		player.activate_flashlight()

func physics_update(delta: float) -> void:
	var move_dir := _get_camera_relative_direction()
	var speed := _resolve_speed()
	player.apply_movement(move_dir, speed, delta)
	player.apply_gravity(delta)

func _resolve_speed() -> float:
	if player.input.is_sprinting:
		return player.sprint_speed
	return player.move_speed

func _get_camera_relative_direction() -> Vector3:
	var cam_basis = player.camera_controller.get_camera_basis()
	var input := player.input.move_direction
	var direction = cam_basis.z * input.z + cam_basis.x * input.x
	direction.y = 0.0
	return direction.normalized()
