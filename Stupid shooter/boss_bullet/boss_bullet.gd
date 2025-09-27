extends Area2D
var speed:int = 500
func _process(delta):
	position.y+= speed*delta
	if position.y >= 648:
		queue_free()
