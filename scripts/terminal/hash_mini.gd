extends Window
@onready var window = $Window
@onready var vbox = $parent/VBoxContainer
@onready var next_button = $parent/VBoxContainer/Button

var banks = ["BOFA", "Techcombank", "WellsFargo",  "BOfIndia"]

func _on_window_close_requested():
	window.hide()

func load_json(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	var content = file.get_as_text()
	file.close()
	
	var val = JSON.parse_string(content)
	
	return val
	
func save_json(path: String, changed_data: Dictionary):
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("Cannot open file: %s" % path)
		return
	
	var json_text = JSON.stringify(changed_data, "\t")  
	file.store_string(json_text)
	file.close()
	print("worked")

var data = load_json("res://data.json")	
var mg_data = load_json("res://mini_games.json")
var stage = preload("res://scenes/terminal miscs/encryption_stage.tscn")
	
var day = str(int(data["Day"]))
var context = mg_data[day]["HASH"]
var count = 0
	
func _ready():
	#stage 1 of the encryption
	var stage_one = stage.instantiate()
	stage_one.name = "e"
	var Lparent = $parent/VBoxContainer/Button.get_parent()
	
	vbox.add_child(stage_one)
	
	var ref_index = Lparent.get_children().find($parent/VBoxContainer/Button)
	var text_node = stage_one.get_node("VBoxContainer/HBoxContainer/text")
	
	text_node.text = Encrypter.caesar_cypher(mg_data[day]["HASH"]["Stage 1"], randi_range(6, 12))
	
	Lparent.move_child(stage_one, ref_index)

	count = 1
	next_button.pressed.connect(_on_NextButton_pressed)
	count += 1
	
	Lparent.get_node("LineEdit").connect("text_submitted", Callable(self, "_on_command_entered"))
	
func _on_NextButton_pressed():
	if count <= 3:
		
		if vbox.has_node("e") :
			vbox.get_node("e").queue_free() 
	
		if vbox.has_node("encryption stage"):
			vbox.get_node("encryption stage").queue_free()
			
		var stage_after = stage.instantiate()
		vbox.add_child(stage_after)
		
		var Lparent = $parent/VBoxContainer/Button.get_parent()
		var ref_index = Lparent.get_children().find($parent/VBoxContainer/Button)
			
		var text_node = stage_after.get_node("VBoxContainer/HBoxContainer/text")
		text_node.text = Encrypter.hex_cipher(mg_data[day]["HASH"]["Stage %s" % str(count)])
		
		Lparent.move_child(stage_after, ref_index)
		
		count += 1
	

func _on_command_entered(text: String):
	var tokens = text.strip_edges().split(" ")
	var ans = mg_data[day]["HASH"]["Answer"].strip_edges().split(" ")
	var given = tokens.slice(0,3)
	
	if ans == given:
		var day_str = str(int(data["Day"]))
		var bank_key = banks[int(day_str) - 1]

		if not data.has(day_str):
			data[day_str] = {}
		if not data[day_str].has(bank_key):
			data[day_str][bank_key] = {}

		data[day_str][bank_key]["UNSECURED_PORTS"] = [tokens[3]]

		save_json("res://data.json", data)
		
	else:
		DataReader.data["FBIMeter"] += 30
