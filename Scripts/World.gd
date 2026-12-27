extends Node3D

@export var world_name = "Nigeria"
@export var starting_city = "Lagos"

var current_region = "Lagos"

func _ready():
    print("POLICE COMMAND: NIGERIA")
    print("Current region: ", current_region)

func change_region(region_name: String):
    current_region = region_name
    print("Entering region: ", current_region)
