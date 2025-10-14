extends Label

@export var data_file_path: String = "res://data.json"

# The _process function runs continuously, 60+ times per second.
func _process(delta):
	# Call the update function on every frame.
	update_display()

func update_display():
	var file = FileAccess.open(data_file_path, FileAccess.READ)
	# This check is important to prevent constant error spam if the file is missing.
	if file == null:
		return

	var data = JSON.parse_string(file.get_as_text())
	if data == null:
		return

	var balance_value = data.get("Balance", 0.0)
	
	# To avoid updating the text unnecessarily, only update it if it has changed.
	var new_text = "Balance: $%.2f" % balance_value
	if self.text != new_text:
		self.text = new_text
