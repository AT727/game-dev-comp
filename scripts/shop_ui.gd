extends Control

# Drag and drop your Shop_Item.tscn here in the Inspector
@export var shop_item_scene: PackedScene

# Container that will hold all the item cards
@onready var items_container = $"Main_Panel/VBox_Main_Content/Center_Item_Row (CenterContainer)/HBox_Items (HBoxContainer)"

func _ready():
	_populate_items()
	update_money_label()
	
	
func update_money_label():
	$BG/TopBar/MoneyLabel.text = "Wallet: $" + str(GameState.money)
	

func _populate_items():
	# Example data – you can replace this with your actual item list later
	var items = [
		{"name": "Overclock Serum", "price": 500},
		{"name": "Firewall Booster", "price": 350},
		{"name": "Data Worm", "price": 600},
	]

	for item in items:
		var new_item = shop_item_scene.instantiate()
		new_item.item_name = item["name"]
		new_item.price = item["price"]
		new_item.connect("buy_pressed", Callable(self, "_on_item_bought"))
		items_container.add_child(new_item)

func _on_item_bought(item_data):
	if GameState.spend_money(item_data["price"]):
		print("Bought:", item_data["name"])
		update_money_label()
	else:
		print("Not enough money to buy", item_data["name"])

		
