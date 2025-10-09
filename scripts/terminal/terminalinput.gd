extends Control

@onready var terminal_parent = $Window/Parent/VBoxContainer
@onready var original_terminal = $Window/Parent/VBoxContainer.find_child("Terminal Input", true, false)
@onready var window = $Window


# preload your TerminalInput scene
var TerminalInputScene = preload("res://scenes/terminal miscs/Input.tscn")
var displayText = preload("res://scenes/terminal miscs/displayText.tscn")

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
	
	var new_text = displayText.instantiate()
	new_text.get_node("Text").text = processed_string
	
	terminal_parent.add_child(new_text)
	
	var new_terminal = TerminalInputScene.instantiate()
	
	terminal_parent.add_child(new_terminal)
	
	var new_input_field = new_terminal.get_node("Input")
	new_input_field.connect("text_submitted", Callable(self, "_on_command_entered"))
