extends HBoxContainer

# --- Individual Access Switches ---
# Change these from 'false' to 'true' to test each hacked scene.
var has_access_bofa = false
var has_access_wellsfargo = true
var has_access_techcombank = false
var has_access_boi = false
# ---------------------------------

# This dictionary holds both the "normal" and "hacked" scene paths for each bank.
var scene_map = {
	"bofa": {
		"normal": "res://scenes/browser/BOfA/BOfAmain.tscn",
		"hacked": "res://scenes/browser/BOfA/BOfAhacked.tscn"
	},
	"wellsfargo": {
		"normal": "res://scenes/browser/WellsFargo/WelllsFargo.tscn",
		"hacked": "res://scenes/browser/WellsFargo/WellsFargohacked.tscn"
	},
	"techcombank": {
		"normal": "res://scenes/browser/Techcombank/Techcombank.tscn",
		"hacked": "res://scenes/browser/Techcombank/TechcombankHacked.tscn"
	},
	"boi": {
		"normal": "res://scenes/browser/BOI/BOI.tscn",
		"hacked": "res://scenes/browser/BOI/BOIhacked.tscn"
	}
}

func _ready():
	# Connect the signals for all the button children.
	for button in get_children():
		if button is Button:
			button.pressed.connect(_on_bank_button_pressed.bind(button.name))

func _on_bank_button_pressed(button_name: String):
	var formatted_name = button_name.to_lower()
	
	if not scene_map.has(formatted_name):
		print("No scene path defined for button: ", button_name)
		return

	var scene_path: String 
	var has_access = false # Default to no access

	# Check the specific boolean for the clicked button
	match formatted_name:
		"bofa":
			has_access = has_access_bofa
		"wellsfargo":
			has_access = has_access_wellsfargo
		"techcombank":
			has_access = has_access_techcombank
		"boi":
			has_access = has_access_boi

	# Use the result of the match statement to pick the correct path
	if has_access:
		scene_path = scene_map[formatted_name]["hacked"]
	else:
		scene_path = scene_map[formatted_name]["normal"]
	
	# Change the scene.
	get_tree().change_scene_to_file(scene_path)
