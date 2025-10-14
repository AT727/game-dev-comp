extends Window

@onready var window = $Window
@onready var server_container = $Panel/Server
@onready var connection_container = $Panel/Connections    # unused for Line2D (kept in case you want it)
@onready var panel = $Panel

@export var total_nodes: int = 10
@export var safe_nodes: int = 7
@export var unsafe_nodes: int = 3
@export var node_radius: int = 32
@export var spacing_multiplier: float = 3.8
@export var max_tries: int = 500

var spawned_positions: Array = []
var nodes_info: Array = [] 
var lives: int = 3
var btns: Array = []

var temp_line: Array = []
var temp_bool: Array = []
var pattern: Array = []
var can_click: bool = false
var current_index: int = 0 

var connections: Array = []   
var lines_by_pair := {}      

func _ready() -> void:
	randomize()
	popup_centered()

	create_main_node()
	create_nodes(panel)
	generate_pattern()
	show_pattern()

func create_main_node():
	var diameter = node_radius * 2

	var btn = TextureButton.new()
	btn.custom_minimum_size = Vector2(diameter, diameter)
	btn.position = Vector2(100, 450)
	btn.focus_mode = Control.FOCUS_NONE

	var img = Image.create(diameter, diameter, false, Image.FORMAT_RGBA8)
	var center = Vector2(node_radius, node_radius)
	for y in range(diameter):
		for x in range(diameter):
			var coord = Vector2(x, y)
			if coord.distance_to(center) <= node_radius - 0.5:
				img.set_pixel(x, y, Color(0, 0.3, 0, 1.0))
			else:
				img.set_pixel(x, y, Color(0,0,0,0))
				
	var img1 = Image.create(diameter, diameter, false, Image.FORMAT_RGBA8)
	var center1 = Vector2(node_radius, node_radius)
	for y in range(diameter):
		for x in range(diameter):
			var coord = Vector2(x, y)
			if coord.distance_to(center1) <= node_radius - 0.5:
				img1.set_pixel(x, y, Color(0, 0.1, 0, 1.0))
			else:
				img1.set_pixel(x, y, Color(0,0,0,0))

	var tex = ImageTexture.create_from_image(img)
	var tex_hover = ImageTexture.create_from_image(img1)
	
	btn.texture_normal = tex
	btn.texture_hover = tex_hover
	btn.texture_pressed = tex

	# example main node connection (index 1)
	btn.pressed.connect(Callable(self, "_on_node_pressed").bind(btn, 1, true))
	server_container.add_child(btn)

	var btn1 = TextureButton.new()
	btn1.custom_minimum_size = Vector2(diameter, diameter)
	btn1.position = Vector2(850, 100)
	btn1.focus_mode = Control.FOCUS_NONE

	var img2 = Image.create(diameter, diameter, false, Image.FORMAT_RGBA8)
	var center2 = Vector2(node_radius, node_radius)
	for y in range(diameter):
		for x in range(diameter):
			var coord = Vector2(x, y)
			if coord.distance_to(center2) <= node_radius - 0.5:
				img2.set_pixel(x, y, Color(0, 0.3, 0, 1.0))
			else:
				img2.set_pixel(x, y, Color(0,0,0,0))
				
	var img3 = Image.create(diameter, diameter, false, Image.FORMAT_RGBA8)
	var center4 = Vector2(node_radius, node_radius)
	for y in range(diameter):
		for x in range(diameter):
			var coord = Vector2(x, y)
			if coord.distance_to(center4) <= node_radius - 0.5:
				img3.set_pixel(x, y, Color(0, 0.1, 0, 1.0))
			else:
				img3.set_pixel(x, y, Color(0,0,0,0))

	var tex2 = ImageTexture.create_from_image(img2)
	var tex_hover2 = ImageTexture.create_from_image(img3)
	
	btn1.texture_normal = tex2
	btn1.texture_hover = tex_hover2
	btn1.texture_pressed = tex

	# example main node connection (index 1)
	btn1.pressed.connect(Callable(self, "_on_node_pressed").bind(btn1, 1, true))
	server_container.add_child(btn1)

func create_nodes(parent_panel: Control) -> void:
	spawned_positions.clear()
	nodes_info.clear()
	btns.clear()

	for i in range(unsafe_nodes):
		var pos = node_position(parent_panel)
		spawn_node(parent_panel, pos, false, i)

	for i in range(safe_nodes):
		var pos = node_position(parent_panel)
		spawn_node(parent_panel, pos, true, unsafe_nodes + i)


# --------------------
func spawn_node(parent_panel: Control, pos: Vector2, is_safe: bool, index: int) -> void:
	var btn = TextureButton.new()
	var diameter = node_radius * 2
	btn.custom_minimum_size = Vector2(diameter, diameter)
	btn.position = pos - Vector2(node_radius, node_radius)
	btn.focus_mode = Control.FOCUS_NONE

	# procedural circle image
	var img = Image.create(diameter, diameter, false, Image.FORMAT_RGBA8)
	var center = Vector2(node_radius, node_radius)
	for y in range(diameter):
		for x in range(diameter):
			var coord = Vector2(x, y)
			var color: Color
			if is_safe:
				color = Color(0.2, 0.8, 0.2, 1.0)
			else:
				color = Color(0.9, 0.2, 0.2, 1.0)

			if coord.distance_to(center) <= node_radius - 0.5:
				img.set_pixel(x, y, color)
			else:
				img.set_pixel(x, y, Color(0,0,0,0))
				
	var img1 = Image.create(diameter, diameter, false, Image.FORMAT_RGBA8)
	var center1 = Vector2(node_radius, node_radius)
	for y in range(diameter):
		for x in range(diameter):
			var coord = Vector2(x, y)
			var color: Color
			if is_safe:
				color = Color(0.2, 0.6, 0.2, 1.0)
			else:
				color = Color(0.6, 0.2, 0.2, 1.0)

			if coord.distance_to(center1) <= node_radius - 0.5:
				img1.set_pixel(x, y, color)
			else:
				img1.set_pixel(x, y, Color(0,0,0,0))

	var tex = ImageTexture.create_from_image(img)
	var tex_hover = ImageTexture.create_from_image(img1)
	
	btn.texture_normal = tex
	btn.texture_hover = tex_hover
	btn.texture_pressed = tex

	# connect pressed; bind index and safety info and pass the button last
	btn.pressed.connect(Callable(self, "_on_node_pressed").bind(btn, index, is_safe))

	# track
	btns.append(btn)
	parent_panel.add_child(btn)
	nodes_info.append({"btn": btn, "safe": is_safe, "index": index})


# --------------------
func node_position(_parent_panel: Control):
	var tries = 0
	
	while true:
		var rx = randi_range(150, 850)
		var ry = randi_range(100, 500)
		var pos = Vector2(rx, ry)

		var ok = true
		for p in spawned_positions:
			if p.distance_to(pos) < node_radius * 2.5:
				ok = false
				break
		if ok or tries > max_tries:
			spawned_positions.append(pos)
			return pos
		tries += 1

func connect_servers(node_a: TextureButton, node_b: TextureButton, is_safe1: bool, is_safe2: bool) -> void:
	var index_a = _find_index_for_btn(node_a)
	var index_b = _find_index_for_btn(node_b)
	if index_a == -1 or index_b == -1:
		print("connect_servers: could not find index for one of buttons")
		return

	var a = index_a
	var b = index_b
	if a > b:
		var tmp = a
		a = b
		b = tmp

	var pair_key = str(a) + "_" + str(b)
	if pair_key in lines_by_pair:
		return

	if is_safe1 and is_safe2:
		var line = Line2D.new()
		line.width = 4
		line.default_color = Color(0.1, 0.7, 0.9, 1.0)

		var pos1 = node_a.get_global_position() + node_a.get_size() * 0.5
		var pos2 = node_b.get_global_position() + node_b.get_size() * 0.5

		line.add_point(pos1)
		line.add_point(pos2)

		connection_container.add_child(line)
		
		connections.append([a, b])
		lines_by_pair[pair_key] = line
	else:
		
		lives -= 1
		if lives < 0:
			lives = 0
		print("Unsafe connection! lives left:", lives)
		_flash_buttons_red(node_a, node_b)


# --------------------
func _find_index_for_btn(btn: TextureButton) -> int:
	for info in nodes_info:
		if info.has("btn") and info["btn"] == btn:
			return info["index"]
	return -1

func generate_pattern():
	pattern.clear()
	for info in nodes_info:
		if info["safe"]:
			pattern.append(info["btn"])

# quick flash helper for unsafe connection
func _flash_buttons_red(btn_a: TextureButton, btn_b: TextureButton) -> void:
	
	var orig_a = btn_a.modulate
	var orig_b = btn_b.modulate
	btn_a.modulate = Color(1, 0, 0, 1)
	btn_b.modulate = Color(1, 0.5, 0.5, 1)
	var t = get_tree().create_timer(1)
	t.timeout.connect(Callable(self, "_restore_modulates").bind(btn_a, orig_a, btn_b, orig_b))

func _restore_modulates(btn_a: TextureButton, orig_a: Color, btn_b: TextureButton, orig_b: Color) -> void:
	if btn_a:
		btn_a.modulate = orig_a
	if btn_b:
		btn_b.modulate = orig_b

func show_pattern():
	var i = 0
	_show_next(i)

func _show_next(i: int):
	if i >= pattern.size():
		can_click = true
		return

	var btn = pattern[i]
	glow_node(btn)
	await get_tree().create_timer(1).timeout
	reset_node(btn)
	await get_tree().create_timer(0.2).timeout

	_show_next(i + 1)

func glow_node(button: TextureButton):
	button.scale = Vector2(1.3, 1.3)
	button.modulate = Color(0, 1, 0, 1)
	
func reset_node(btn: TextureButton):
	btn.scale = Vector2(1, 1)
	btn.modulate = Color(1, 1, 1, 1)

func _on_node_pressed(btn: TextureButton, _index: int, is_safe: bool) -> void:
	temp_line.append(btn)
	temp_bool.append(is_safe)

	if temp_line.size() >= 2 and temp_bool.size() >= 2:
		
		var a_btn = temp_line[0]
		var b_btn = temp_line[1]
		var a_safe = temp_bool[0]
		var b_safe = temp_bool[1]

		connect_servers(a_btn, b_btn, a_safe, b_safe)

		temp_line.clear()
		temp_bool.clear()
		
	if not can_click:
		return

	if btn != pattern[current_index]:
		lives -= 1
		"lost one"
		Game_over(false)
		can_click = false
		return

	print("Correct node clicked!")
	current_index += 1

	if current_index >= pattern.size():
		Game_over(true)
		can_click = false

func load_json(path):
	var file = FileAccess.open(path, FileAccess.READ)
	var content = file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(content)
	
	return data

func save_json(path: String, changed_data: Dictionary):
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("Cannot open file: %s" % path)
		return
	
	var json_text = JSON.stringify(changed_data, "\t")  
	file.store_string(json_text)
	file.close()

func Game_over(cond: bool):
	var context = load_json("res://mini_games.json")
	var data = load_json("res://data.json")
	if cond:
		var day = data["Day"]
		context[day]["sneak"]["Access"] = true
		
		save_json("res://mini_games.json", context)
		print("won")
	else:
		print("lost")
		DataReader.data["FBIMeter"] += 10
		queue_free()
		
