extends Control

#buttons for apps
@onready var tutorialButton = $Background/TutorialButton
@onready var terminalButton = $Background/TerminalButton



#scenes for apps
@onready var tutorialScene = preload("res://scenes/Tutorial.tscn")
@onready var terminalScene = preload("res://scenes/terminal.tscn")
@onready var FBIAttackScene = preload("res://scenes/FBIAttack.tscn")

#the apps
var tutorial_app: Node = null
var terminal_app: Node = null
var FBIAttack_app: Node = null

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
		
	if FBIAttack_app == null:
		FBIAttack_app = FBIAttackScene.instantiate()
		add_child(FBIAttack_app)
		FBIAttack_app.hide()
		
	
	

func _ready():
	initApps()
	
	FBIAttack_app.call("start_attack")
	tutorialButton.pressed.connect(tutorial_app.openWindow)
	terminalButton.pressed.connect(terminal_app.openWindow)
	
	

	
	 
