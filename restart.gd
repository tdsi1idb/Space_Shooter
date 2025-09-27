extends Button

func _ready():
	# Allow this button to still work when the game is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed)

func _on_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()
