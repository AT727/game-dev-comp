class_name CLI

static var  commands = ["dig", "scan", "hash", "break", "sneak", "bridge", "transfer"]

static func dig():
	return

static func check(text: String):
	var tokens = text.strip_edges().split(" ")
	
	var command = tokens[1]
	
	if command == commands[0]:
		return
	
	elif command == commands[1]:
		return 	
	elif command == commands[2]:
		
		return
		
	elif command == commands[3]:
		return
		
	elif command == commands[4]:
		return
		
	elif command == commands[5]:
		return
		
	elif command == commands[6]:
		return
	
