extends Node2D
var bullet_scene = preload("res://Bullets/bullet.tscn") 
var dir: = 0
var speed: = 300
var player_half_width: = 20
var shoot_time: = 1.0
var shoot_count = 0.0
var bullet
var player_health = 5

func _on_area_entered(area: Area2D) -> void:
	if area.name == "boss_bullet":
		player_health-=1
		area.queue_free()
		
func _process(delta):
	shoot_count+= 3 * delta
	if Input.is_action_pressed("Shoot") and shoot_count>shoot_time:
		shoot_count=0
		bullet = bullet_scene.instantiate()
		bullet.position.x = position.x
		bullet.position.y = position.y - 30
		get_parent().get_node("Bullets").add_child(bullet)
	if Input.is_action_pressed("Left"):
		dir = -1
	elif Input.is_action_pressed("Right"):
		dir = 1
	else:
		dir = 0
	position.x = clamp(position.x+dir*speed*delta, 20 , 400 - player_half_width)
	
	if player_health<=0:
		queue_free()
		get_tree().paused = true
		var restart: = get_parent().get_node("UI").get_node("Restart")
		restart.visible = true
	
