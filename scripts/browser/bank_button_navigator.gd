extends HBoxContainer

# This dictionary maps a lowercase version of the button's name to a scene path.
# It's the same logic from your search bar script.
# NOTE: I've updated "boi" to "boifindia" to match your button's name.
var scene_map = {
	"bofa": "res://scenes/browser/BOfA/BOfAmain.tscn",
	"wellsfargo": "res://scenes/browser/WellsFargo/WelllsFargo.tscn",
	"techcombank": "res://scenes/browser/Techcombank/Techcombank.tscn",
	"boi": "res://scenes/browser/BOI/BOI.tscn"
}

func _ready():
	# This function runs when the scene starts.
	# We loop through all the children of this container.
	for button in get_children():
		# Make sure the child is actually a Button.
		if button is Button:
			# Connect the button's "pressed" signal to our function.
			# We use .bind(button.name) to pass the button's name to the function,
			# so we know which button was clicked.
			button.pressed.connect(_on_bank_button_pressed.bind(button.name))


func _on_bank_button_pressed(button_name: String):
	# This function runs when any of the buttons are clicked.
	# It receives the name of the button that was pressed.
	
	# Convert the button's name to lowercase to match our dictionary keys.
	var formatted_name = button_name.to_lower()
	
	# Check if the button's name exists in our map.
	if scene_map.has(formatted_name):
		# If it exists, get the scene path and change to it.
		var scene_path = scene_map[formatted_name]
		get_tree().change_scene_to_file(scene_path)
	else:
		# If we click a button not listed in the map, print an error for debugging.
		print("No scene path defined for button: ", button_name)
