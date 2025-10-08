extends Resource

class_name Encrypter

static func caesar_cypher(text: String, shift):
	
	shift = shift % 26
	
	var result = ""
	
	for i in text.length():
		var ch = text[i]
		var code = ord(ch)
		
		if code >= 65 and code <= 90:
			var base = 65
			var pos = code - base
			var new_pos = (pos + shift)  % 26
			result +=char(base + new_pos)
			
		elif code >= 97 and code <= 122:
			var base = 97
			var pos = code - base
			var new_pos = (pos + shift) % 26
			result += char(base + new_pos)
		else:
			result += ch
	
	return result

static func hex_cipher(text: String) -> String:
	var bytes = text.to_utf8_buffer()   # Godot 3.x method
	var hex_result := ""
	for b in bytes:
		hex_result += "%02x" % b
	return hex_result
