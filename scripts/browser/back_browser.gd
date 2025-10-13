extends Button

func _ready():
	# Connects the button's "pressed" signal to our function.
	self.pressed.connect(_on_button_pressed)

func _on_button_pressed():
	# Changes the scene to the specified path.
	get_tree().change_scene_to_file("res://scenes/browser/browser.tscn")
