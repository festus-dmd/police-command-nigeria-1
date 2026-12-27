
extends CharacterBody3D

@export var vehicle_name: String = "Police Patrol SUV"
@export var acceleration: float = 8.0
@export var max_speed: float = 25.0
@export var steering_speed: float = 2.0

var engine_on = false
var siren_on = false
var lights_on = false
var interior_view = false

var fuel = 100.0
var vehicle_condition = 100.0
var distance_travelled = 0.0

@onready var exterior_camera = get_node_or_null("ExteriorCamera")
@onready var interior_camera = get_node_or_null("InteriorCamera")


func _ready():
    print("Police vehicle ready: ", vehicle_name)


# ENGINE MANAGEMENT
func start_engine():
    if fuel <= 0.0:
        print("Cannot start: vehicle has no fuel.")
        return

    if vehicle_condition <= 0.0:
        print("Vehicle requires repairs.")
        return

    engine_on = true
    print("Engine started.")


func stop_engine():
    engine_on = false
    velocity = Vector3.ZERO
    print("Engine stopped.")


# POLICE LIGHTS AND SIREN
func toggle_siren():
    siren_on = !siren_on
    print("Siren: ", "ON" if siren_on else "OFF")


func toggle_lights():
    lights_on = !lights_on
    print("Police lights: ", "ON" if lights_on else "OFF")


# CAMERA MANAGEMENT
func switch_camera():
    interior_view = !interior_view

    if exterior_camera:
        exterior_camera.current = not interior_view

    if interior_camera:
        interior_camera.current = interior_view

    print("Camera view: ", "Interior" if interior_view else "Exterior")


# FUEL MANAGEMENT
func refuel(amount: float):
    if amount <= 0.0:
        return

    fuel = clamp(fuel + amount, 0.0, 100.0)
    print("Fuel level: ", fuel, "%")


func get_fuel_level():
    return fuel


# VEHICLE REPAIR
func repair_vehicle(amount: float):
    if amount <= 0.0:
        return

    vehicle_condition = clamp(vehicle_condition + amount, 0.0, 100.0)
    print("Vehicle condition: ", vehicle_condition, "%")


# VEHICLE INFORMATION
func get_vehicle_information():
    return {
        "name": vehicle_name,
        "fuel": fuel,
        "condition": vehicle_condition,
        "engine": engine_on,
        "siren": siren_on,
        "lights": lights_on,
        "distance": distance_travelled
    }


# VEHICLE MOVEMENT
func _physics_process(delta):
    if not engine_on or fuel <= 0.0 or vehicle_condition <= 0.0:
        velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
        velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)
        move_and_slide()
        return

    var throttle = Input.get_axis("brake", "accelerate")
    var steering = Input.get_axis("steer_left", "steer_right")

    rotate_y(-steering * steering_speed * delta)

    var forward = -global_transform.basis.z

    var previous_velocity = velocity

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

    distance_travelled += Vector2(
        velocity.x,
        velocity.z
    ).length() * delta
