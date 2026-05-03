extends Interactable

func _on_interact() -> void:
	if not InventoryManager.has_item("gas"):
		# Show "You need a wrench" prompt
		UI.show_feedback("You need gas(x6)")
		return
	InventoryManager.remove_item(InventoryManager.get_item("gas"))
	# Proceed with the action
