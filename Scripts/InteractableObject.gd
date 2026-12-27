
extends StaticBody3D

@export var object_name: String = "Building Door"
var is_open = false


func interact(_player):
	is_open = not is_open

	if is_open:
		print(object_name, " opened")
	else:
		print(object_name, " closed")
    
