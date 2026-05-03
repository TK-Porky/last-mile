extends RefCounted
class_name PlayerInput

# Player input data
var is_sprinting: bool = false
var interact_pressed: bool = false
var flashlight_pressed: bool = false
var move_direction: Vector3 = Vector3.ZERO

# Initialize the input
func _init() -> void:
	move_direction = Vector3.ZERO
	is_sprinting = false

# Clear the input
func clear() -> void:
	move_direction = Vector3.ZERO
	is_sprinting = false

# Update the input
func update() -> void:
	var raw := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	move_direction = Vector3(raw.x, 0.0, raw.y)
	is_sprinting = Input.is_action_pressed("sprint")
	interact_pressed = Input.is_action_just_pressed("interact")
	flashlight_pressed = Input.is_action_just_pressed("flashlight")
