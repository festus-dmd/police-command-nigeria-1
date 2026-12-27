extends CharacterBody3D

@export var vehicle_name: String = "Police Patrol SUV"
@export var acceleration: float = 8.0
@export var max_speed: float = 25.0
@export var steering_speed: float = 2.0

var engine_on = false
var siren_on = false
var interior_view = false
var fuel = 100.0

@onready var exterior_camera = get_node_or_null("ExteriorCamera")
@onready var interior_camera = get_node_or_null("InteriorCamera")

func start_engine():
    engine_on = true

func stop_engine():
    engine_on = false
    velocity = Vector3.ZERO

func toggle_siren():
    siren_on = !siren_on

func switch_camera():
    interior_view = !interior_view

    if exterior_camera:
        exterior_camera.current = not interior_view

    if interior_camera:
        interior_camera.current = interior_view

func refuel(amount: float):
    fuel = clamp(fuel + amount, 0.0, 100.0)

func _physics_process(delta):
    if not engine_on or fuel <= 0.0:
        return

    var throttle = Input.get_axis("brake", "accelerate")
    var steering = Input.get_axis("steer_left", "steer_right")

    rotate_y(-steering * steering_speed * delta)

    var forward = -global_transform.basis.z

    velocity.x = move_toward(
        velocity.x,
        forward.x * throttle * max_speed,
        acceleration * delta
    )

    velocity.z = move_toward(
        velocity.z,
        forward.z * throttle * max_speed,
        acceleration * delta
    )

    if abs(throttle) > 0.0:
        fuel = max(fuel - delta * 0.02, 0.0)

    move_and_slide()
