extends Control

@onready var terminal_parent = $Window/Parent/VBoxContainer
@onready var original_terminal = $Window/Parent/VBoxContainer.find_child("Terminal Input", true, false)
@onready var window = $Window


# preload your TerminalInput scene
var TerminalInputScene = preload("res://scenes/terminal miscs/Input.tscn")
var displayText = preload("res://scenes/terminal miscs/displayText.tscn")
<<<<<<< HEAD
var hashmini = preload("res://scenes/terminal miscs/hash_minigame.tscn")
var sneakmini = preload("res://scenes/terminal miscs/sneak_mini1.tscn")
=======
>>>>>>> 79adfcb0396d1e2e76711aeb8446a1b99a60fab8

var cli = CLI.new()

func _ready():
	# Connect the signal from the original LineEdit
	window.close_requested.connect(
		func(): window.hide()
	)
	
	window.hide()
	var input_field = original_terminal.get_node("Input")
	input_field.connect("text_submitted", Callable(self, "_on_command_entered"))
	
func openWindow():
	window.show()
	window.grab_focus()

func _on_command_entered(text: String):
	if text.strip_edges() == "":
		return
	
	var input_Text = original_terminal.get_node("Input").text
	
	var tokens = text.strip_edges().split(" ")
	var a = []
	var processed_string = ""
	
	if tokens[1] == "dig":
		a = CLI.dig(tokens[2])
		processed_string = CLI.string_processor(a, 0)
		
	if tokens[1] == "scan":
		a = CLI.scan(tokens[2])
		processed_string = CLI.string_processor(a, 1)
<<<<<<< HEAD
		
	if tokens[1] == "hash":
		if not CLI.hash(tokens[2]).size() == 0:
			a = CLI.hash(tokens[2])
			processed_string = CLI.string_processor(a, 2)
		else:
			processed_string = ""
			cont  = false
			var hashinstantiate = hashmini.instantiate()
			add_child(hashinstantiate)
			
			hashinstantiate.popup_centered()
			
			hashinstantiate.close_requested.connect(func():
				hashinstantiate.hide()
				
			)
			
	if tokens[1] == "break":
		var data = CLI.load_json("res://data.json")
		var day = str(int(data["Day"]))
		
		if data[day][tokens[2]]["UNSECURED_PORTS"].size() == 0:
			CLI.Break(tokens[2])
		else:
			processed_string = "Unsecured ports already present."
			
	if tokens[1] == "sneak":
		CLI.sneak(tokens[2])
		processed_string = ""
		cont = false
		
		var sneakinstance = sneakmini.instantiate()
		add_child(sneakinstance)
		sneakinstance.popup_centered()
		
		sneakinstance.close_requested.connect(func(): sneakinstance.hide())
	
	if tokens[1] == "bridge":
		processed_string = CLI.bridge(tokens[2], tokens[3])
	
	if tokens[1] == "transfer":
		processed_string = CLI.transfer(tokens[2])
=======
>>>>>>> 79adfcb0396d1e2e76711aeb8446a1b99a60fab8
	
	var new_text = displayText.instantiate()
	new_text.get_node("Text").text = processed_string
	
	terminal_parent.add_child(new_text)
	
	var new_terminal = TerminalInputScene.instantiate()
	
	terminal_parent.add_child(new_terminal)
	
	var new_input_field = new_terminal.get_node("Input")
	new_input_field.connect("text_submitted", Callable(self, "_on_command_entered"))
