extends PanelContainer

@export var anim_player: AnimationPlayer
# Path to your JSON data file. You can change this in the Inspector.
@export var data_file_path: String = "res://data.json"

func _ready():
	scale = Vector2(1.0, 1.0)

func _on_mouse_entered():
	anim_player.play("hover_in")

func _on_mouse_exited():
	anim_player.play("hover_out")

# This function handles all input events, including clicks.
func _gui_input(event: InputEvent):
	# We only care about the left mouse button being pressed down.
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		
		# --- New: Play the click animation ---
		if anim_player:
			anim_player.play("pressed")
		
		# --- 1. Load and Parse the JSON File ---
		var file = FileAccess.open(data_file_path, FileAccess.READ)
		if file == null:
			printerr("Failed to open data file: ", data_file_path)
			return
		
		var data = JSON.parse_string(file.get_as_text())
		if data == null:
			printerr("Failed to parse JSON from file: ", data_file_path)
			return

		# --- 2. Modify the Values ---
		data["Balance"] -= 20000.0
		data["timeLimit_FBI"] += 3.0
		
		# Optional: Print the new values to the output log to confirm the change
		print("Button clicked! New Balance: ", data["Balance"], ", New Lives: ", data["numLives"])

		# --- 3. Save the Modified Data Back to the File ---
		var json_string = JSON.stringify(data, "\t") # The "\t" makes it neatly formatted
		file = FileAccess.open(data_file_path, FileAccess.WRITE)
		file.store_string(json_string)
