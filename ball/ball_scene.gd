extends CharacterBody2D

var direction := Vector2.RIGHT
var speed := 200.0
var size := Vector2(1.0,1.0)

func _process(delta):
	position += direction * speed * delta
	self.scale = size
	if position.x > get_viewport_rect().size.x + 100:
		queue_free()
