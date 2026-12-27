extends Node3D

@export var building_name: String = "Building"
@export_enum("House", "Police Station", "Hospital", "Shopping Centre", "Office", "Prison")
var building_type: String = "House"

@export var is_enterable: bool = true

var player_nearby = false
var player_inside = false

signal building_entered(building_name)
signal building_exited(building_name)

func enter_building():
    if not is_enterable or player_inside:
        return

    player_inside = true
    building_entered.emit(building_name)
    print("Entered: ", building_name)

func exit_building():
    if not player_inside:
        return

    player_inside = false
    building_exited.emit(building_name)
    print("Exited: ", building_name)

func _process(_delta):
    if player_nearby and Input.is_action_just_pressed("interact"):
        enter_building()

func _on_area_3d_body_entered(body):
    if body is CharacterBody3D:
        player_nearby = true

func _on_area_3d_body_exited(body):
    if body is CharacterBody3D:
        player_nearby = false
