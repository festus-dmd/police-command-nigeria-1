extends Node3D

@export var building_name: String = "Building"
@export var is_enterable: bool = true

var player_nearby = false

func _process(_delta):
    if player_nearby and Input.is_action_just_pressed("interact"):
        enter_building()

func enter_building():
    if is_enterable:
        print("Entering: ", building_name)

func exit_building():
    print("Leaving: ", building_name)

func _on_area_3d_body_entered(body):
    if body is CharacterBody3D:
        player_nearby = true

func _on_area_3d_body_exited(body):
    if body is CharacterBody3D:
        player_nearby = false
