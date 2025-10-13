extends LineEdit

# This dictionary maps the search text to the scene path.
# Note: Search terms are converted to lowercase to make them case-insensitive.
var scene_map = {
	"bofa": "res://scenes/browser/BOfA/BOfAmain.tscn",
	"wellsfargo": "res://scenes/browser/WellsFargo/WelllsFargo.tscn",
	"techcombank": "F:/Passion/Coding/bigdickgame/jork/game-dev-comp/scenes/browser/Techcombank/Techcombank.tscn",
	"boi": "F:/Passion/Coding/bigdickgame/jork/game-dev-comp/scenes/browser/BOI/BOI.tscn"
}

func _ready():
	# Connect the text_submitted signal to our custom function.
	# This function will run when the user presses Enter.
	self.text_submitted.connect(_on_text_submitted)

func _on_text_submitted(input_text: String):
	# Make the search case-insensitive by converting the input to lowercase.
	var formatted_input = input_text.strip_edges().to_lower()
	
	# Check if the entered text exists as a key in our scene_map.
	if scene_map.has(formatted_input):
		# If it exists, get the corresponding scene path.
		var scene_path = scene_map[formatted_input]
		# Change the scene.
		get_tree().change_scene_to_file(scene_path)
	else:
		# Optional: Give feedback if the command is not recognized.
		print("Command not recognized: ", input_text)
		# You could also clear the text or show an error label.
		self.text = ""
