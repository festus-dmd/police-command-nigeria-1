extends Node

signal inventory_changed
signal item_added(item_name, quantity)
signal item_removed(item_name, quantity)

var inventory: Dictionary = {}

var item_categories = {
	"Police Equipment": [
		"Walkie-Talkie",
		"Flashlight",
		"Handcuffs",
		"Body Camera",
		"First Aid Kit",
		"Protective Vest"
	],
	"Personal Items": [
		"House Keys",
		"Car Keys",
		"Mobile Phone",
		"Wallet"
	],
	"Household Items": [
		"Dog Food",
		"Food",
		"Water"
	]
}


func add_item(item_name: String, quantity: int = 1) -> bool:
	if item_name.strip_edges().is_empty() or quantity <= 0:
		return false

	if not inventory.has(item_name):
		inventory[item_name] = 0

	inventory[item_name] += quantity

	item_added.emit(item_name, quantity)
	inventory_changed.emit()

	return true


func remove_item(item_name: String, quantity: int = 1) -> bool:
	if quantity <= 0 or not inventory.has(item_name):
		return false

	if inventory[item_name] < quantity:
		return false

	inventory[item_name] -= quantity

	if inventory[item_name] <= 0:
		inventory.erase(item_name)

	item_removed.emit(item_name, quantity)
	inventory_changed.emit()

	return true


func has_item(item_name: String, quantity: int = 1) -> bool:
	return inventory.get(item_name, 0) >= quantity


func get_item_quantity(item_name: String) -> int:
	return inventory.get(item_name, 0)


func get_inventory() -> Dictionary:
	return inventory.duplicate(true)


func get_categories() -> Dictionary:
	return item_categories.duplicate(true)


func clear_inventory():
	inventory.clear()
	inventory_changed.emit()
