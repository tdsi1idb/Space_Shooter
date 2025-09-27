extends Node2D

var enemy = preload("res://enemy.tscn")
var boss = preload("res://boss.tscn")

var enemy_counter = 0
var timer: Timer
var enemy_instance
var boss_instance

func _ready():
	get_parent().get_node("Bar's Area").area_entered.connect(_the_end)
	timer = Timer.new()
	add_child(timer)
	timer.wait_time = 1.2
	timer.autostart = true
	timer.timeout.connect(_create_enemy)
	timer.start()

func _create_enemy():
	enemy_counter += 1

	if enemy_counter < 10:
		
		enemy_instance = enemy.instantiate()
		get_parent().get_node("Enemies").add_child(enemy_instance)    
	elif enemy_counter == 10:
		
		timer.stop()
		_create_boss()

func _create_boss():
	boss_instance = boss.instantiate()
	boss_instance.position = Vector2(500, 200) 
	get_parent().add_child(boss_instance)

func _the_end(area: Area2D):
	if area is Enemy:
		get_tree().paused = true
		var restart: = get_parent().get_node("UI").get_node("Restart")
		restart.visible = true
