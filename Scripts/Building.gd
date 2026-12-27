
extends Node3D

@export var building_name: String = "Building"

@export_enum(
    "House",
    "Police Station",
    "Hospital",
    "Shopping Centre",
    "Office",
    "Prison",
    "Court",
    "School",
    "Bank",
    "Restaurant"
)
var building_type: String = "House"

@export var is_enterable: bool = true
@export var interior_scene: PackedScene

var player_nearby = false
var player_inside = false
var current_player: CharacterBody3D

signal building_entered(building_name)
signal building_exited(building_name)

func _ready():
    print("Building registered: ", building_name)
    print("Building type: ", building_type)


# PLAYER DETECTION
func _on_area_3d_body_entered(body):
    if body is CharacterBody3D:
        player_nearby = true
        current_player = body


func _on_area_3d_body_exited(body):
    if body == current_player:
        player_nearby = false
        current_player = null


# BUILDING ENTRY
func enter_building():
    if not is_enterable:
        print("This building is restricted.")
        return

    if player_inside or not player_nearby:
        return

    player_inside = true
    building_entered.emit(building_name)

    print("Entering: ", building_name)

    if interior_scene:
        var interior = interior_scene.instantiate()
        get_tree().root.add_child(interior)
        interior.set_meta("building_name", building_name)


# BUILDING EXIT
func exit_building():
    if not player_inside:
        return

    player_inside = false
    building_exited.emit(building_name)

    print("Exiting: ", building_name)


# BUILDING INFORMATION
func get_building_information():
    return {
        "name": building_name,
        "type": building_type,
        "enterable": is_enterable,
        "occupied": player_inside
    }


func get_building_name():
    return building_name


func get_building_type():
    return building_type


func is_player_inside():
    return player_inside
