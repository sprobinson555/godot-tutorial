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


func _on_button_pressed() -> void:
	set_process(not is_processing())
	
func _ready():
	var timer = get_node("Timer")
	timer.timeout.connect(_on_timer_timeout)
	
func _on_timer_timeout():
	visible = not visible
	
