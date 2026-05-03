extends Interactable
class_name PickupInteractable

@export var item: ItemData

func _ready() -> void:
	interaction_label = "Pick up " + item.label

func _on_interact() -> void:
	var success = InventoryManager.add_item(item)
	if success:
		queue_free()
	else:
		UI.show_feedback("Can't carry any more.")
		pass
