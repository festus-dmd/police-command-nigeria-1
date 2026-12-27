
extends StaticBody3D

@export var object_name: String = "Building Door"
@export var open_angle: float = 90.0
@export var animation_speed: float = 0.5

var is_open = false
var is_animating = false


func interact(_player):
	if is_animating:
		return

	is_open = not is_open
	is_animating = true

	var target_angle = deg_to_rad(open_angle if is_open else 0.0)

	var tween = create_tween()
	tween.tween_property(
		self,
		"rotation:y",
		target_angle,
		animation_speed
	)

	tween.finished.connect(func():
		is_animating = false
		print(object_name, " opened" if is_open else " closed")
	)
