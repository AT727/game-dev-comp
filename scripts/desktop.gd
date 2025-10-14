extends Control

#buttons for apps
@onready var tutorialButton = $Background/TutorialButton
@onready var terminalButton = $Background/TerminalButton
@onready var browserButton = $Background/BrowserButton # New: Reference to the browser button
@onready var shopButton = $Background/ShopButton
@onready var livesLabel = $Background/Label

#scenes for apps
var tutorialScene = preload("res://scenes/Tutorial.tscn")
var terminalScene = preload("res://scenes/terminal.tscn")
var FBIAttackScene = preload("res://scenes/FBIAttack.tscn")
var ShopScene = preload("res://scenes/Shop_UI.tscn")

#the apps
var tutorial_app: Node = null
var terminal_app: Node = null
var FBIAttack_app: Node = null
var shop_app: Node = null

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
	
	if shop_app == null:
		shop_app = ShopScene.instantiate()
		add_child(shop_app)
		shop_app.hide()
		
# New: Function to handle the browser button click
func _on_browser_button_pressed():
	get_tree().change_scene_to_file("res://scenes/browser/browser.tscn")


func _ready():
	initApps()
	
	tutorialButton.pressed.connect(tutorial_app.openWindow)
	terminalButton.pressed.connect(terminal_app.openWindow)
	
	# New: Connect the browser button's pressed signal to our new function
	browserButton.pressed.connect(_on_browser_button_pressed)
	shopButton.pressed.connect(shop_app.openWindow)

	
	
	

func _process(delta: float):
	if DataReader.data["FBIMeter"] > 90:
		DataReader.data["FBIMeter"] -= 50
		FBIAttack_app.start_attack()
	
	if DataReader.data["numLives"] < 1:
		DataReader.data["numLives"] += 3 #so it doesn't loop
		get_tree().change_scene_to_file("res://scenes/GameOver.tscn")
		
	livesLabel.text = "Number of Lives: " + str(DataReader.data["numLives"])
	
	
	
	
