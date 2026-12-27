extends CharacterBody3D

@export var character_name: String = "Civilian"
@export var character_role: String = "Civilian"
@export var movement_speed: float = 2.0

var destination: Vector3
var is_moving = false

func _ready():
    destination = global_position

func set_destination(new_destination: Vector3):
    destination = new_destination
    is_moving = true

func _physics_process(delta):
    if is_moving:
        var direction = global_position.direction_to(destination)

        velocity.x = direction.x * movement_speed
        velocity.z = direction.z * movement_speed

        if global_position.distance_to(destination) < 0.3:
            is_moving = false
            velocity.x = 0
            velocity.z = 0

        move_and_slide()
