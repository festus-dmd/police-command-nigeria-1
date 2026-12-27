extends CharacterBody3D

signal dog_state_changed(new_state)
signal dog_fed
signal dog_following

@export var dog_name: String = "Buddy"
@export var movement_speed: float = 3.0
@export var follow_distance: float = 2.5

var owner: Node3D = null
var is_owned = false
var is_following = false
var is_resting = false

var hunger = 100.0
var happiness = 100.0

var current_state = "Idle"


func adopt_dog(player: Node3D):
	if is_owned:
		return false

	owner = player
	is_owned = true
	print(dog_name, " has joined your household.")
	return true


func follow_owner():
	if not is_owned or owner == null:
		return

	is_following = true
	is_resting = false
	change_state("Following")
	dog_following.emit()


func stay():
	is_following = false
	change_state("Staying")


func rest():
	is_following = false
	is_resting = true
	change_state("Resting")


func feed(amount: float = 25.0):
	if amount <= 0.0:
		return

	hunger = clamp(hunger + amount, 0.0, 100.0)
	happiness = clamp(happiness + 5.0, 0.0, 100.0)
	dog_fed.emit()


func play():
	happiness = clamp(happiness + 15.0, 0.0, 100.0)
	hunger = clamp(hunger - 5.0, 0.0, 100.0)
	change_state("Playing")


func change_state(new_state: String):
	current_state = new_state
	dog_state_changed.emit(current_state)


func get_dog_information() -> Dictionary:
	return {
		"name": dog_name,
		"owned": is_owned,
		"following": is_following,
		"resting": is_resting,
		"hunger": hunger,
		"happiness": happiness,
		"state": current_state
	}


func _physics_process(delta):
	if not is_owned:
		return

	hunger = max(hunger - delta * 0.03, 0.0)

	if is_following and owner != null:
		var distance = global_position.distance_to(
			owner.global_position
		)

		if distance > follow_distance:
			var direction = global_position.direction_to(
				owner.global_position
			)

			velocity.x = direction.x * movement_speed
			velocity.z = direction.z * movement_speed
			move_and_slide()
		else:
			velocity.x = 0.0
			velocity.z = 0.0
