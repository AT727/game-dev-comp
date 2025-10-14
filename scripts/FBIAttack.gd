extends Control

@onready var word_label = $Window/ColorRect/Label
@onready var input = $Window/ColorRect/LineEdit
@onready var timer_label = $Window/ColorRect/TimerLabel
@onready var window = $Window
@onready var timer = $Window/ColorRect/Timer
 
var target_text = ""
var active = false
var time_limit = 25;

func _ready():
	window.hide()
	timer.one_shot = false;
	timer.process_mode = Node.PROCESS_MODE_ALWAYS
	input.text_submitted.connect(_on_text_submitted)

func start_attack():
	active = true
	target_text = _get_random_text()
	word_label.text = target_text
	input.text = ""
	timer.timeout.connect(_on_timer_timeout)
	window.show()
	window.grab_focus()
	timer.start(time_limit)
	timer_label.text = str(timer.time_left)
	
func _process(delta):
	if not active:
		return
	if timer.is_stopped():
		return
	timer_label.text = str(round(timer.time_left * 100) / 100) + " s"
	
func _on_timer_timeout():
	await _end_attack(false)

func _on_text_submitted(text):
	if text.strip_edges() == target_text:
		_end_attack(true)

func _end_attack(success: bool):
	var data = load_json("res://data.json")
	
	active = false
	timer.stop()
	if success:
		word_label.text = "✅ Success!"
		DataReader.data["FBIMeter"] -= 40
		
	else:
		word_label.text = "❌ Time’s up!"
		data["numLives"] -= 1
	await get_tree().create_timer(1.5).timeout
	window.queue_free()
	
func _get_random_text	() -> String:
	var text = [
		"sudo fail2ban-client set nginx-reqban banip 198.51.100.23",
		"sudo iptables -I INPUT -s 203.0.113.45 -j DROP && echo \"blocked\"",
		"sudo key add rule inet filter input ip saddr 198.51.100.0/24 drop",
		"sudo ufw deny from 198.51.100.23 to any comment 'ddos-block'",
		"sudo tcpdump -i eth0 -c 1000 -w /tmp/spike.pcap",
		"sudo iptables -I INPUT -s <IP> -j DROP && echo \"blocked <IP>\"",
		"sudo fail2ban-client status nginx-reqban | grep 'Banned IP list'",
		"sudo iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT",
		"/usr/bin/echo \">> INITIALIZING: SYNAPSE LINK\" ; sleep .2 ; /usr/bin/echo \">> LINK: ESTABLISHED",
		"fork --spawn=shadow_agent --stealth=on ; monitor --attach shadow_agent --live",
		"sudo printf '[%s] %s\n' \"$(date +%T)\" \"[ACCESS: DENIED — FBIOPERAtOR]\"",
		"sudo echo ? '>>> user/vault/main: MOUNTED (read-only)' && sudo echo '[SECURE: TRUE]'"]
	return text[randi() % text.size()]
	
	
static func load_json(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	var content = file.get_as_text()
	file.close()
	
	var data = JSON.parse_string(content)
	
	return data
