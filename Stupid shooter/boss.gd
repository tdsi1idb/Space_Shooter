class_name Boss
extends Area2D

var speed: float = 150
var tween: Tween
var boss_health:float = 50
var boss_bullet:PackedScene = preload("res://boss_bullet/boss_bullet.tscn")
var shootTime:float = 1.0
var shootCounter= 0
var boss_bullet_instance
var smallship:PackedScene = preload("res://Smallship/small_ship.tscn")
var smallship_instance
var smallship_time = 2.0
var smallship_counter = 0
var blast:PackedScene = preload("res://blast.tscn")
var orb = preload("res://orb.tscn")
#To determine its postion after spawn

func _ready() -> void:
	
	randomize()
	position = Vector2(200, 10)  # start at x=200, y=10
	await get_tree().create_timer(1.0).timeout
	_move_randomly()
	
	get_parent().get_node("Bar's Area").area_entered.connect(_the_end)

func _move_randomly() -> void:
	# Pick a random target x between 0 and 400
	var target_x = randf_range(0, 400)
	var target_pos = Vector2(target_x, 10)  # y is always 10

	# Create a tween for smooth movement
	tween = create_tween()
	var duration = abs(position.x - target_x) / speed
	tween.tween_property(self, "position", target_pos, duration)

	# When tween finishes, pick a new target
	tween.finished.connect(_move_randomly)



func _on_area_entered(area: Area2D) -> void:
	if area.name == "Bullet's Area" :
		area.get_parent().queue_free()
		boss_health -= 1
		
		
func _process(delta):
	smallship_counter += delta
	shootCounter+=2*delta
	if shootCounter>shootTime:
		shootCounter = 0
		boss_bullet_instance = boss_bullet.instantiate()
		boss_bullet_instance.position = position + Vector2(0, 100)
		get_parent().get_node("bossBullets").add_child(boss_bullet_instance)
	
	if boss_health<=0:
		queue_free()
		var blast_instance = blast.instantiate()
		blast_instance.position = position + Vector2(0, 100)
		get_parent().get_node("Blast").add_child(blast_instance)
		var orb_instance = orb.instantiate()
		get_parent().get_node("Orb").add_child(orb_instance)
		orb_instance.position = position + Vector2(10, 100)
		
	elif boss_health <= 30 and boss_health>=0 and smallship_counter> smallship_time:
		smallship_counter = 0
		smallship_instance = smallship.instantiate()
		get_parent().get_node("SmallSHips").add_child(smallship_instance)
		smallship_instance.position = position + Vector2(10, 100)
		
func _the_end(area: Area2D):
	if area is SmallShip:
		get_tree().paused = true
		var restart: = get_parent().get_node("UI").get_node("Restart")
		restart.visible = true
