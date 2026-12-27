extends CharacterBody3D

@export var vehicle_name: String = "Personal Car"
@export var acceleration: float = 7.0
@export var max_speed: float = 22.0
@export var steering_speed: float = 1.8
@export var braking_power: float = 12.0
@export var purchase_price: int = 5000000

var owned = false
var engine_on = false
var fuel = 100.0
var condition = 100.0
var distance_travelled = 0.0


func purchase(economy: Node) -> bool:
	if owned:
		return false

	if not economy.spend_money(
		purchase_price,
		"Purchased " + vehicle_name
	):
		return false

	owned = true
	print("Vehicle purchased: ", vehicle_name)
	return true


func start_engine() -> bool:
	if not owned or fuel <= 0.0 or condition <= 0.0:
		return false

	engine_on = true
	return true


func stop_engine():
	engine_on = false
	velocity = Vector3.ZERO


func refuel(amount: float):
	if amount > 0.0:
		fuel = clamp(fuel + amount, 0.0, 100.0)


func repair(amount: float):
	if amount > 0.0:
		condition = clamp(condition + amount, 0.0, 100.0)


func get_vehicle_information() -> Dictionary:
	return {
		"name": vehicle_name,
		"owned": owned,
		"engine": engine_on,
		"fuel": fuel,
		"condition": condition,
		"distance": distance_travelled
	}


func _physics_process(delta):
	if not engine_on or not owned:
		return

	if fuel <= 0.0 or condition <= 0.0:
		stop_engine()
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

	distance_travelled += Vector2(
		velocity.x,
		velocity.z
	).length() * delta
