extends PanelContainer
signal buy_pressed(item_data)

@export var item_name: String = "Overclock Serum"
@export var price: int = 500
@export var icon: Texture2D

@onready var name_label = $VBox_Content/Name_Label
@onready var icon_space = $VBox_Content/Icon_Space
@onready var price_label = $VBox_Content/Price_Label
@onready var buy_button = $VBox_Content/Buy_Button
@onready var glow = $Background/Glow
@onready var buy_sound = $BuySound  # if you added it

# Colors
var normal_modulate = Color8(255,255,255) # default
var hover_overlay_alpha = 70  # best controlled via Color8 alpha in Glow

func _ready():
	name_label.text = item_name
	price_label.text = "₵ " + str(price)
	if icon:
		icon_space.texture = icon

	buy_button.connect("pressed", Callable(self, "_on_buy_pressed"))

	# connect mouse signals (if not connected in editor)
	# self.mouse_entered.connect(Callable(self, "_on_mouse_entered"))
	# self.mouse_exited.connect(Callable(self, "_on_mouse_exited"))

func _on_buy_pressed():
	if buy_sound:
		buy_sound.play()
	emit_signal("buy_pressed", {"name": item_name, "price": price})

func _on_mouse_entered():
	# Fade in the glow
	if glow:
		var target_color = glow.color
		target_color.a = 0.35
		create_tween().tween_property(glow, "color:a", target_color.a, 0.12)

	# Scale effect (Godot 4 uses 'scale' instead of 'rect_scale')
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(1.06, 1.06), 0.12)

func _on_mouse_exited():
	if glow:
		create_tween().tween_property(glow, "color:a", 0.0, 0.12)

	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(self, "scale", Vector2(1, 1), 0.18)
