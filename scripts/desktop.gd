extends Control

#buttons for apps
@onready var tutorialButton = $Background/TutorialButton
@onready var terminalButton = $Background/TerminalButton
<<<<<<< HEAD
=======
@onready var browserButton = $Background/BrowserButton # New: Reference to the browser button
>>>>>>> 79adfcb0396d1e2e76711aeb8446a1b99a60fab8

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
		
	
# New: Function to handle the browser button click
func _on_browser_button_pressed():
	# This changes the entire scene to the browser
	get_tree().change_scene_to_file("res://scenes/browser/browser.tscn")


func _ready():
	initApps()
	
	tutorialButton.pressed.connect(tutorial_app.openWindow)
	terminalButton.pressed.connect(terminal_app.openWindow)
	
	# New: Connect the browser button's pressed signal to our new function
	browserButton.pressed.connect(_on_browser_button_pressed)
	
	if DataReader.itemData["FBIMeter"] >= 70:
		FBIAttack_app.start_attack()
	
