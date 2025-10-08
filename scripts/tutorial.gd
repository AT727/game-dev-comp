extends Control

@onready var window = $Window

func _ready():
	window.close_requested.connect(closeWindow)
	window.hide() # start hidden unless opened manually

func openWindow():
	window.show()
	window.grab_focus()

func closeWindow():
	window.hide()
