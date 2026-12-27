
extends Node

var current_target: Node = null


func set_target(target: Node):
	current_target = target


func clear_target():
	current_target = null


func interact(player: Node3D):
	if current_target == null:
		print("No interactive object nearby.")
		return

	if not is_instance_valid(current_target):
		current_target = null
		return

	if current_target.has_method("interact"):
		current_target.interact(player)
	else:
		print("This object cannot be interacted with.")


func get_current_target():
	return current_target
