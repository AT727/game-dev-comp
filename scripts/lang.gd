#This function is to read the JSON data.
#I created a class here to use in terminal window to check which command is being used and how to use it
extends Resource

class_name CLI

static var  commands = ["dig", "scan", "hash", "break", "sneak", "bridge", "transfer"]

static func load_json():
	var file = FileAccess.open("res://data.json", FileAccess.READ)
	var content = file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(content)
	
	return data

static func save_json(path: String, changed_data: Dictionary):
	var file = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		push_error("Cannot open file: %s" % path)
		return
	
	var json_text = JSON.stringify(changed_data, "\t")  
	file.store_string(json_text)
	file.close()
	print("worked")


static func hash(text: String):
	var data = load_json()
	
	var day = str(int(data["Day"]))
	
	if data[day][text]["UNSECURED_PORTS"].size() == 0:
		return []
	else:
		var context = data[day][text]["UNSECURED_PORTS"]
		
		return context

static func dig(text: String):
	var data = load_json()
	var day = str(int(data["Day"]))
	
	var context = []
	
	context.append(data[day][text]["IP"])
	context.append(data[day][text]["PORTS"]) 
	
	var users = []
	
	for i in data[day][text]["USERS"]:
		users.append(i)
	
	context.append(users)
	
	return context
	
static func scan(text: String):
	var data = load_json()
	var day = str(int(data["Day"]))
	
	var context = data[day][text]["UNSECURED_PORTS"]
	
	return context
	
static func Break(text: String):
	var data = load_json()
	var day = str(int(data["Day"]))
	
	data[day][text]["Access"] = true
	
	save_json("res://data.json", data)
	
static func string_processor(arr: Array = [], code: int = -1):
	
	if code == 0:
		var ports = str(arr[1])
		var users = str(arr[2])
	
		var string = "IP: %s \n PORTS %s\n Users %s" % [arr[0], ports, users]
	
		return string
		
	if code == 1:
		var string = "%s" % [str(arr)]
		return string
		
	if code == 2:
		var uns_ports = "%s" % str(arr)
		return uns_ports
