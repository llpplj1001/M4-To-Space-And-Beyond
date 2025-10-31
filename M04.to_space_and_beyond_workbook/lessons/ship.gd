extends Sprite2D

var max_speed := 600.0
var velocity := Vector2(0, 0)
var boost_speed := 1000.0

func _process(delta: float) -> void:
	var direction := Vector2(0, 0)
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up" , "move_down")
	if Input.is_action_just_pressed("boost_speed"):
		max_speed += boost_speed
	

	velocity = direction * max_speed
	position += velocity * delta
	rotation = velocity.angle()
