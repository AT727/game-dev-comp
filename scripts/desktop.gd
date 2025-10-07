extends Control

@onready var button = $Background/ColorRect/Button
@onready var tutorialScene = preload("res://Scenes/Tutorial.tscn")

var tutorial_app: Node = null

func openApp(scene: PackedScene):	
	
	if tutorial_app == null:
		tutorial_app = scene.instantiate()
		add_child(tutorial_app)
	else:
		tutorial_app.openWindow()
	print(button)

func _ready():
	button.pressed.connect(
	func(): openApp(tutorialScene) 
	)
	 
