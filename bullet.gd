extends Node2D
var speed:int = 500
func _process(delta):
	position.y+= speed*delta*-1
	if position.y <= 1:
		queue_free()
