extends Control

#buttons for apps
@onready var tutorialButton = $Background/TutorialButton
@onready var terminalButton = $Background/TerminalButton

#scenes for apps
@onready var tutorialScene = preload("res://Scenes/Tutorial.tscn")
@onready var terminalScene = preload("res://scenes/terminal.tscn")

#the apps
var tutorial_app: Node = null
var terminal_app: Node = null

#func to open the inserted scene
func initApps():	
	if tutorial_app == null:
		tutorial_app = tutorialScene.instantiate()
		add_child(tutorial_app)
		tutorial_app.hide()
		
	if terminal_app == null:
		terminal_app = terminalScene.instantiate()
		add_child(terminal_app)
		terminal_app.hide()
	
	

func _ready():
	initApps()
	
	tutorialButton.pressed.connect(tutorial_app.openWindow)
	
	#tutorialButton.pressed.connect(
		#func(): openApp(tutorialScene) 
	#)
	#
	#terminalButton.pressed.connect(
		#func(): openApp(terminalScene) 
	#)
	
	
	 
