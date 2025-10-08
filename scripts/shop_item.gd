extends PanelContainer
signal buy_pressed(item_data)

@export var item_name: String = "Overclock Serum"
@export var price: int = 500
@export var icon: Texture2D

@onready var name_label = $VBox_Content/Name_Label
@onready var icon_space = $VBox_Content/Icon_Space
@onready var price_label = $VBox_Content/Price_Label
@onready var buy_button = $VBox_Content/Buy_Button

var normal_color = Color(0.1, 0.1, 0.1, 1)
var hover_color = Color(0.25, 0.25, 0.25, 1)

func _ready():
	name_label.text = item_name
	price_label.text = "$" + str(price)
	if icon:
		icon_space.texture = icon
	buy_button.connect("pressed", Callable(self, "_on_buy_pressed"))
	mouse_filter = Control.MOUSE_FILTER_PASS


func _on_buy_pressed():
	#print("Buy button clicked on: ", item_name)
	$BuySound.play()
	await get_tree().create_timer(0.2).timeout
	emit_signal("buy_pressed", { "name": item_name, "price": price })
	
func _on_mouse_entered():
	modulate = hover_color

func _on_mouse_exited():
	modulate = normal_color
