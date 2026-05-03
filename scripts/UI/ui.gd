extends CanvasLayer

@onready var slots: Array = $HBoxContainer.get_children()
@onready var feedback_label: Label = $FeedbackLabel
@onready var interaction_prompt: Label = %InteractionPrompt

func _ready() -> void:
	InventoryManager.inventory_changed.connect(_redraw)
	_redraw()

func show_feedback(message: String) -> void:
	feedback_label.text = message
	feedback_label.visible = true
	await get_tree().create_timer(2.0).timeout
	feedback_label.visible = false

func _redraw() -> void:
	var items = InventoryManager.items

	for i in slots.size():
		var slot = slots[i]
		var icon: TextureRect = slot.get_node("Icon")

		if i < items.size():
			icon.texture = items[i].icon
			icon.visible = true
		else:
			icon.texture = null
			icon.visible = false
