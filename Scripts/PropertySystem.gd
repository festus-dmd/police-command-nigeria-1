extends Node

signal property_purchased(property_name)
signal property_rented(property_name)
signal property_released(property_name)

var properties = {
	"Starter Apartment": {
		"price": 1000000,
		"rent": 100000,
		"owned": false,
		"rented": false
	},
	"Luxury Apartment": {
		"price": 25000000,
		"rent": 1500000,
		"owned": false,
		"rented": false
	},
	"Modern Mansion": {
		"price": 500000000,
		"rent": 25000000,
		"owned": false,
		"rented": false
	},
	"Luxury Estate": {
		"price": 90000000000,
		"rent": 500000000,
		"owned": false,
		"rented": false
	}
}

var current_property = ""


func buy_property(property_name: String, economy: Node):
	if not properties.has(property_name):
		return false

	var property = properties[property_name]

	if property["owned"] or property["rented"]:
		return false

	if not economy.spend_money(
		property["price"],
		"Purchased " + property_name
	):
		return false

	property["owned"] = true
	current_property = property_name
	property_purchased.emit(property_name)

	return true


func rent_property(property_name: String, economy: Node):
	if not properties.has(property_name):
		return false

	var property = properties[property_name]

	if property["owned"] or property["rented"]:
		return false

	if not economy.spend_money(
		property["rent"],
		"Rented " + property_name
	):
		return false

	property["rented"] = true
	current_property = property_name
	property_rented.emit(property_name)

	return true


func release_property(property_name: String):
	if not properties.has(property_name):
		return false

	var property = properties[property_name]

	if not property["rented"]:
		return false

	property["rented"] = false

	if current_property == property_name:
		current_property = ""

	property_released.emit(property_name)

	return true


func get_current_property() -> String:
	return current_property


func get_property_list() -> Dictionary:
	return properties


func owns_property(property_name: String) -> bool:
	if not properties.has(property_name):
		return false

	return properties[property_name]["owned"]
