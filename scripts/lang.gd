#This function is to read the JSON data.
#I created a class here to use in terminal window to check which command is being used and how to use it
extends Resource



class_name CLI

static var  commands = ["dig", "scan", "hash", "break", "sneak", "bridge", "transfer"]

static func load_json(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	var content = file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(content)
	
	return data

static func hash(text: String):
	var data = load_json("res://data.json")
	
	if data[text]["UNSECURED_PORTS"].size() == 0:
		return

static func dig(text: String):
<<<<<<< HEAD
	var data = load_json("res://data.json")
	var day = str(int(data["Day"]))
=======
	var data = load_json()
>>>>>>> 79adfcb0396d1e2e76711aeb8446a1b99a60fab8
	
	var context = []
	
	context.append(data[text]["IP"])
	context.append(data[text]["PORTS"]) 
	
	var users = []
	
	for i in data[text]["USERS"]:
		users.append(i)
	
	context.append(users)
	
	return context
	
static func scan(text: String):
<<<<<<< HEAD
	var data = load_json("res://data.json")
	var day = str(int(data["Day"]))
=======
	var data = load_json()
>>>>>>> 79adfcb0396d1e2e76711aeb8446a1b99a60fab8
	
	var context = data[text]["UNSECURED_PORTS"]
	
	return context
	
<<<<<<< HEAD
static func Break(text: String):
	var data = load_json("res://data.json")
	var day = str(int(data["Day"]))
	
	data[day][text]["Access"] = true
	
	save_json("res://data.json", data)
	
static func sneak(text: String):
	var data = load_json("res://data.json")
	var day = str(int(data["Day"]))
	
	data[day][text]["Access"] = true
	
	save_json("res://data.json", data)
	
static func bridge(text: String, user: String):
	var data = load_json("res://data.json")
	var day = str(int(data["Day"]))
	
	var access = data[day][text]["Access"]
	
	var context = load_json("res://mini_games.json")
	
	if access and user != "clear":
		context[day]["Bridge"]["User"] = user
		
		save_json("res://mini_games.json", context)
		
		return "Done"
	elif access and user == "clear":
		context[day]["Bridge"]["User"] = ""
		save_json("res://mini_games.json", context)
		
		return "Cleared"
	else:
		return "Access denied"
		
static func transfer(text: String):
	var data = load_json("res://data.json")
	var context = load_json("res://mini_games.json")
	
	var day = str(int(data["Day"]))
	
	var user = context[day]["Bridge"]["User"]
	
	if user:
		data["Balance"] += data[day][text]["USERS"][user]["Balance"]
		data[day][text]["USERS"][user]["Balance"] = 0
		
		save_json("res://data.json", data)
		
		return "transfered"
		
	else:
		return "no Bridge formed"
	
static func string_processor(arr: Array = [], code: int = -1):
=======
static func string_processor(arr: Array, code: int):
>>>>>>> 79adfcb0396d1e2e76711aeb8446a1b99a60fab8
	
	if code == 0:
		var ports = str(arr[1])
		var users = str(arr[2])
	
		var string = "IP: %s \n PORTS %s\n Users %s" % [arr[0], ports, users]
	
		return string
		
	if code == 1:
		var string = "%s" % [str(arr)]
		return string
