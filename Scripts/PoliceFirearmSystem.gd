extends Node

signal firearm_equipped(firearm_name)
signal firearm_holstered
signal ammunition_changed(amount)
signal firearm_stored

var firearms = {
	"Service Pistol": {
		"issued": true,
		"condition": 100,
		"ammunition": 12,
		"stored": true
	},
	"Police Shotgun": {
		"issued": false,
		"condition": 100,
		"ammunition": 0,
		"stored": true
	}
}

var selected_firearm = ""
var is_equipped = false


func issue_firearm(firearm_name: String) -> bool:
	if not firearms.has(firearm_name):
		return false

	firearms[firearm_name]["issued"] = true
	firearms[firearm_name]["stored"] = true
	return true


func equip_firearm(firearm_name: String) -> bool:
	if not firearms.has(firearm_name):
		return false

	var firearm = firearms[firearm_name]

	if not firearm["issued"] or firearm["stored"]:
		return false

	selected_firearm = firearm_name
	is_equipped = true

	firearm_equipped.emit(firearm_name)
	return true


func holster_firearm():
	if not is_equipped:
		return

	is_equipped = false
	firearm_holstered.emit()


func store_firearm(firearm_name: String) -> bool:
	if not firearms.has(firearm_name):
		return false

	firearms[firearm_name]["stored"] = true

	if selected_firearm == firearm_name:
		is_equipped = false
		selected_firearm = ""

	firearm_stored.emit()
	return true


func retrieve_firearm(firearm_name: String) -> bool:
	if not firearms.has(firearm_name):
		return false

	if not firearms[firearm_name]["issued"]:
		return false

	firearms[firearm_name]["stored"] = false
	return true


func get_firearm_information(firearm_name: String) -> Dictionary:
	if not firearms.has(firearm_name):
		return {}

	return firearms[firearm_name].duplicate(true)


func get_selected_firearm() -> String:
	return selected_firearm


func is_firearm_equipped() -> bool:
	return is_equipped


func inspect_firearm(firearm_name: String) -> int:
	if not firearms.has(firearm_name):
		return 0

	return firearms[firearm_name]["condition"]
