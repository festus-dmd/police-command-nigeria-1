
extends CharacterBody3D

@export var character_name: String = "Citizen"

@export_enum(
    "Police Officer",
    "Criminal Suspect",
    "Civilian",
    "Driver",
    "Prison Officer",
    "Prison Inmate",
    "Doctor",
    "Trader",
    "Judge",
    "Lawyer",
    "Prosecutor",
    "Court Clerk",
    "Witness",
    "Magistrate",
    "Bailiff"
)
var character_role: String = "Civilian"

@export var movement_speed: float = 2.0
@export var interaction_distance: float = 3.0
@export var idle_time: float = 3.0

var destination: Vector3
var is_moving = false
var player_nearby = false
var current_player: Node3D

enum NPCState {
    IDLE,
    WALKING,
    INTERACTING
}

var current_state = NPCState.IDLE
var idle_timer = 0.0

signal npc_interacted(npc_name, npc_role)
signal npc_state_changed(new_state)


func _ready():
    destination = global_position
    print(character_name, " registered as ", character_role)


func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= 9.8 * delta

    if current_state == NPCState.WALKING:
        move_to_destination()
    elif current_state == NPCState.IDLE:
        idle_timer += delta

    if current_player:
        player_nearby = (
            global_position.distance_to(current_player.global_position)
            <= interaction_distance
        )

    move_and_slide()


# MOVEMENT
func set_destination(new_destination: Vector3):
    destination = new_destination
    is_moving = true
    change_state(NPCState.WALKING)


func move_to_destination():
    var direction = global_position.direction_to(destination)

    velocity.x = direction.x * movement_speed
    velocity.z = direction.z * movement_speed

    if global_position.distance_to(destination) < 0.3:
        velocity.x = 0.0
        velocity.z = 0.0
        is_moving = false
        change_state(NPCState.IDLE)


func stop_moving():
    is_moving = false
    velocity.x = 0.0
    velocity.z = 0.0
    change_state(NPCState.IDLE)


# BASIC AUTONOMOUS BEHAVIOUR
func choose_random_destination(area_size: float = 10.0):
    var random_x = randf_range(-area_size, area_size)
    var random_z = randf_range(-area_size, area_size)

    set_destination(
        global_position + Vector3(random_x, 0.0, random_z)
    )


# PLAYER INTERACTION
func set_nearby_player(player: Node3D):
    current_player = player


func interact_with_player():
    if not player_nearby:
        print("Move closer to interact with ", character_name)
        return

    change_state(NPCState.INTERACTING)
    npc_interacted.emit(character_name, character_role)

    print("Interacting with ", character_name)
    print("Character role: ", character_role)


func finish_interaction():
    change_state(NPCState.IDLE)


# CHARACTER INFORMATION
func get_character_information():
    return {
        "name": character_name,
        "role": character_role,
        "state": get_state_name(),
        "moving": is_moving
    }


func get_state_name():
    match current_state:
        NPCState.IDLE:
            return "Idle"
        NPCState.WALKING:
            return "Walking"
        NPCState.INTERACTING:
            return "Interacting"

    return "Unknown"


func change_state(new_state):
    if current_state == new_state:
        return

    current_state = new_state
    npc_state_changed.emit(get_state_name())
