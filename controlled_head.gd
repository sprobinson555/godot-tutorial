extends Sprite2D

const accel = 1
const natural_deceleration = 0.95

var angular_speed = PI
var velocity = Vector2.ZERO

func _init() -> void:
	rotation = PI/2
	print("control me!")

func _process(delta) -> void:
	var direction = 0
	# Tank controls
	var acceleration = Vector2.ZERO
	if Input.is_action_pressed("ui_left"):
		direction = -1
	if Input.is_action_pressed("ui_right"):
		direction = 1
	if Input.is_action_pressed("ui_up"):
		acceleration = (Vector2.from_angle(rotation) * accel)
	if Input.is_action_pressed("ui_down"):
		acceleration = (Vector2.from_angle(-rotation) * accel)
	var angle_diff = rotation - velocity.angle()
	#print("velocity = ", velocity.angle(), " rotation = ", rotation, " diff = ", angle_diff)
	velocity = velocity.rotated(angle_diff) * natural_deceleration
	#print("post adjust velocity = ", velocity.angle())
	velocity += acceleration
	position += velocity
	rotation += angular_speed * direction * delta
	return
