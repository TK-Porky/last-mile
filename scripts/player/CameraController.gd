extends Node3D
class_name CameraController

@export_category("Sensitivity")
@export var mouse_sensitivity := 0.25

@export_category("Pitch Limits")
@export var pitch_min := -60.0
@export var pitch_max := 60.0

var _pitch: float = 0.0
var _yaw: float = 0.0
var _mouse_delta: Vector2 = Vector2.ZERO

var player: Player

func _ready() -> void:
	player = get_parent() as Player
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func handle_mouse_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		if Input.get_mouse_mode() == Input.MOUSE_MODE_VISIBLE: Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		_mouse_delta = event.relative

func get_camera_basis() -> Basis:
	return global_transform.basis

func _update_rotation(delta: float) -> void:
	_yaw   -= _mouse_delta.x * mouse_sensitivity * delta
	_pitch -= _mouse_delta.y * mouse_sensitivity * delta
	_pitch  = clamp(_pitch, deg_to_rad(pitch_min), deg_to_rad(pitch_max))
	_mouse_delta = Vector2.ZERO
	rotation = Vector3(_pitch, _yaw, 0.0)

func update(delta: float) -> void:
	_update_rotation(delta)
