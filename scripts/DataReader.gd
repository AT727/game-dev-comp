extends Node

var itemData = {}

var data_file_path = "res://data.json"

func _ready():
	itemData = _load_json_file(data_file_path)
	
func _load_json_file(filePath: String):
	if FileAccess.file_exists(filePath):
		var dataFile = FileAccess.open(filePath, FileAccess.READ_WRITE)
		var parsedResult = JSON.parse_string(dataFile.get_as_text())
		
		if parsedResult is Dictionary:
			return parsedResult
		else:
			print("Error reading file")
	
	else: 
		print("File doesn't exist")
