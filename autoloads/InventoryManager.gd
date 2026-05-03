extends Node

signal item_added(item: ItemData)
signal item_removed(item: ItemData)
signal inventory_changed

const MAX_SLOTS := 6

var items: Array[ItemData] = []

func add_item(item: ItemData) -> bool:
	if items.size() >= MAX_SLOTS:
		return false
	items.append(item)
	item_added.emit(item)
	inventory_changed.emit()
	return true

func remove_item(item: ItemData) -> void:
	items.erase(item)
	item_removed.emit(item)
	inventory_changed.emit()

func has_item(item_id: String) -> bool:
	return items.any(func(i): return i.id == item_id)

func get_item(item_id: String) -> ItemData:
	return items.filter(func(i): return i.id == item_id).front()
