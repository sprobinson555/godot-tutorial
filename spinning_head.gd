extends Sprite2D

const speedmult = 0.5

var speed = 400
var angular_speed = PI

func _process(delta):
	#print(delta)
	var delta_adjusted = delta * speedmult
	rotation += angular_speed * delta_adjusted
	var velocity = Vector2.UP.rotated(rotation) * speed
	#print("pre position = ", position)
	position += (velocity * delta_adjusted)
	#print("post position = ", position)
