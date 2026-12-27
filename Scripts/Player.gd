
extends CharacterBody3D

@export var walk_speed: float = 4.0
@export var run_speed: float = 7.0
@export var gravity: float = 9.8
@export var mouse_sensitivity: float = 0.003

var is_running = false
var camera_rotation = 0.0

# POLICE EQUIPMENT
var equipment = [
    "Walkie-Talkie",
    "Taser",
    "Baton",
    "Flashlight",
    "Handcuffs",
    "Body Camera",
    "First Aid Kit",
    "Protective Vest",
    "Police Mobile Terminal"
]

var selected_equipment = 0

# POLICE CAREER PROGRESSION
var career_ranks = [
    "Recruit",
    "Constable",
    "Corporal",
    "Sergeant",
    "Inspector",
    "Chief Inspector",
    "Assistant Superintendent",
    "Deputy Superintendent",
    "Superintendent",
    "Chief Superintendent",
    "Assistant Commissioner",
    "Deputy Commissioner",
    "Commissioner"
]

var promotion_points = [
    0, 100, 250, 450, 700, 1000,
    1400, 1850, 2350, 2900, 3500, 4200, 5000
]

var career_points = 0
var current_rank_index = 0

@onready var camera_pivot = $CameraPivot


func _physics_process(delta):
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir = Input.get_vector(
        "move_left",
        "move_right",
        "move_forward",
        "move_back"
    )

    var direction = (
        transform.basis * Vector3(input_dir.x, 0, input_dir.y)
    ).normalized()

    var speed = run_speed if is_running else walk_speed

    if direction:
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
    else:
        velocity.x = move_toward(velocity.x, 0, walk_speed)
        velocity.z = move_toward(velocity.z, 0, walk_speed)

    move_and_slide()


# MOVEMENT
func set_running(value: bool):
    is_running = value


# CAMERA CONTROL
func rotate_camera(horizontal: float, vertical: float):
    rotate_y(-horizontal * mouse_sensitivity)

    camera_rotation = clamp(
        camera_rotation - vertical * mouse_sensitivity,
        -1.0,
        0.5
    )

    camera_pivot.rotation.x = camera_rotation


# EQUIPMENT MANAGEMENT
func select_equipment(index: int):
    if index >= 0 and index < equipment.size():
        selected_equipment = index
        print("Selected equipment: ", equipment[index])


func get_selected_equipment():
    return equipment[selected_equipment]


# CAREER MANAGEMENT
func add_career_points(points: int):
    if points <= 0:
        return

    career_points += points
    print("Career points: ", career_points)

    check_promotion()


func check_promotion():
    while current_rank_index < career_ranks.size() - 1:
        var next_rank_index = current_rank_index + 1

        if career_points >= promotion_points[next_rank_index]:
            current_rank_index = next_rank_index
            print("PROMOTION! New rank: ", get_current_rank())
        else:
            break


func get_current_rank():
    return career_ranks[current_rank_index]


func get_career_points():
    return career_points


func get_next_promotion_points():
    if current_rank_index >= career_ranks.size() - 1:
        return 0

    return promotion_points[current_rank_index + 1]
