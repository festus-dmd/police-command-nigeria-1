extends Node

signal relationship_changed(npc_name, trust)

var relationships: Dictionary = {}


func register_npc(npc_name: String, role: String):
	if npc_name.is_empty():
		return false

	if relationships.has(npc_name):
		return false

	relationships[npc_name] = {
		"name": npc_name,
		"role": role,
		"trust": 50,
		"interactions": 0,
		"relationship": "Neutral"
	}

	return true


func interact_with_npc(npc_name: String, trust_change: int = 0):
	if not relationships.has(npc_name):
		return false

	var npc = relationships[npc_name]

	npc["trust"] = clamp(
		npc["trust"] + trust_change,
		0,
		100
	)

	npc["interactions"] += 1

	update_relationship(npc_name)

	relationship_changed.emit(
		npc_name,
		npc["trust"]
	)

	return true


func update_relationship(npc_name: String):
	var trust = relationships[npc_name]["trust"]

	if trust >= 80:
		relationships[npc_name]["relationship"] = "Trusted"
	elif trust >= 60:
		relationships[npc_name]["relationship"] = "Friendly"
	elif trust >= 40:
		relationships[npc_name]["relationship"] = "Neutral"
	elif trust >= 20:
		relationships[npc_name]["relationship"] = "Unfriendly"
	else:
		relationships[npc_name]["relationship"] = "Hostile"


func get_relationship(npc_name: String) -> Dictionary:
	if not relationships.has(npc_name):
		return {}

	return relationships[npc_name].duplicate(true)


func get_all_relationships() -> Dictionary:
	return relationships.duplicate(true)


func remove_npc(npc_name: String):
	if relationships.has(npc_name):
		relationships.erase(npc_name)
