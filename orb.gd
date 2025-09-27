extends Area2D

var win = preload("res://you_win.tscn")

@export var speed: float = 150.0
var player: Area2D
var active: bool = true  
var blast: = preload("res://blast.tscn")

func _ready():
	player = get_tree().get_root().get_node("Main/Space/Player")
	
	connect("area_entered", _on_area_entered)

func _process(delta: float):
	if active and player:
		var direction = (player.global_position - global_position).normalized()
		position += direction * speed * delta

func _on_area_entered(area: Area2D) -> void:
	if area.name == "Player":
		queue_free()
		player.queue_free()
		var blast_instance = blast.instantiate()
		get_tree().get_root().get_node("Main/Space/Blast").add_child(blast_instance)
		blast_instance.position.x = position.x
		blast_instance.position.y = position.y
		
		var win_instance = win.instantiate()
		get_tree().get_root().get_node("Main/Space/Win").add_child(win_instance)
		win_instance.position = Vector2(200,324)
		
		await get_tree().create_timer(1.5).timeout
		get_tree().paused = true
		active = false
	
		   
		
