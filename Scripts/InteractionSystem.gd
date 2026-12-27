extends Node

signal interaction_started(object_name)
signal interaction_finished(object_name)

var current_target: Node3D = null
var interaction_distance: float = 3.0
var interaction_active: bool = false


func set_target(target: Node3D):
	current_target = target


func clear_target():
	current_target = null


func can_interact(player: Node3D) -> bool:
	if current_target == null or not is_instance_valid(current_target):
		return false

	return player.global_position.distance_to(
		current_target.global_position
	) <= interaction_distance


func interact(player: Node3D):
	if interaction_active:
		return false

	if not can_interact(player):
		return false

	var object_name = current_target.name

	if current_target.has_method("interact"):
		current_target.interact(player)
	elif current_target.has_method("interact_with_player"):
		current_target.interact_with_player()
	else:
		print("This object has no interaction function.")
		return false

	interaction_active = true
	interaction_started.emit(object_name)

	return true


func finish_interaction():
	if not interaction_active:
		return

	var object_name = "Object"

	if current_target != null and is_instance_valid(current_target):
		object_name = current_target.name

	interaction_active = false
	interaction_finished.emit(object_name)


func get_current_target():
	return current_target
