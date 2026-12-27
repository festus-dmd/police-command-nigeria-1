
extends CanvasLayer

var interact_button: Button


func _ready():
	interact_button = Button.new()
	interact_button.text = "INTERACT"
	interact_button.custom_minimum_size = Vector2(140, 65)
	interact_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	interact_button.position = Vector2(-160, -100)

	add_child(interact_button)

	interact_button.pressed.connect(_on_interact_pressed)


func _on_interact_pressed():
	var player = get_tree().get_first_node_in_group("player")

	if player == null:
		return

	InteractionSystem.interact(player)
