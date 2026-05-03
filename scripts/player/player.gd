extends CharacterBody3D
class_name Player

# Player Physics
@export_category("Movement")
@export var move_speed := 3.0
@export var sprint_speed := 6.0
@export var acceleration := 50.0
@export var gravity_multiplier := 1.0
@export var rotation_speed := 12.0

# Player Input
var input: PlayerInput

# Interactable
var current_interactable: Interactable = null

# Nodes
@onready var camera_controller: CameraController = $CameraController
@onready var state_machine: StateMachine = $StateMachine
@onready var flashlight: SpotLight3D = %Flashlight
@onready var interaction_raycast: RayCast3D = %InteractionRaycast

func _ready() -> void:
	add_to_group("player")
	flashlight.hide()
	UI.interaction_prompt.hide()
	input = PlayerInput.new()
	state_machine.init(self)

func _unhandled_input(event: InputEvent) -> void:
	camera_controller.handle_mouse_input(event)

func _process(delta: float) -> void:
	input.update()
	state_machine.update(delta)
	_update_interaction_target()

func _physics_process(delta: float) -> void:
	state_machine.physics_update(delta)
	camera_controller.update(delta)

func _update_interaction_target() -> void:
	if interaction_raycast.is_colliding():
		var target = interaction_raycast.get_collider()
		if target is Interactable:
			current_interactable = target
			UI.interaction_prompt.text = current_interactable.interaction_label
			UI.interaction_prompt.show()
			return
	UI.interaction_prompt.hide()
	current_interactable = null

# Queries Section

# Movement
func get_speed() -> float:
	return move_speed

# Gravity
func is_grounded() -> bool:
	return is_on_floor()

# Actions Shared Between States Section

# Movement
func apply_movement(direction: Vector3, speed: float, delta: float) -> void:
	velocity = velocity.move_toward(direction * speed, acceleration * delta)
	move_and_slide()

# Gravity
func apply_gravity(delta: float) -> void:
	if is_on_floor() and velocity.y <= 0:
		velocity.y = -0.1
		return
	velocity.y += get_gravity().y * delta

# Actions that can be triggered from any state

func activate_flashlight() -> void:
	if flashlight.visible:
		flashlight.hide()
		return
	flashlight.show()

func try_interact() -> void:
	if current_interactable:
		current_interactable.interact()
