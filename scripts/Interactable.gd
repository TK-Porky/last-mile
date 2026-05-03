extends Node3D
class_name Interactable

signal interacted(interactable: Interactable)

@export var interaction_label := "Interact"

func interact() -> void:
	interacted.emit(self)
	_on_interact()

func _on_interact() -> void:
	print(name + " Interacted!")
	pass
