class_name SmallShip
extends Area2D
var speed = 100
var blast = preload("res://blast.tscn")
func _ready():
	randomize()
	position = Vector2(randi_range(10,400),0)
	
func _process(delta):
	position.y += speed*delta
	

#To delete enemy and bullet after it hits the enemy




func _on_area_entered(area: Area2D) -> void:
	if area.name == "Bullet's Area" :
		area.get_parent().queue_free()
		var blast_instance = blast.instantiate()
		get_tree().get_root().get_node("Main/Space/Blast").add_child(blast_instance)
		blast_instance.position.x = position.x
		blast_instance.position.y = position.y
		blast_instance.scale = Vector2(0.20, 0.20)
		queue_free()
	
