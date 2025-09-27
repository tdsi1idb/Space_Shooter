
extends AnimatedSprite2D

func _ready():
	play("Blast")  # replace "explode" with the name of your animation
	animation_finished.connect(_on_finished)

func _on_finished():
	queue_free()
