extends CharacterBody2D

const SPEED = 1000.0

func _physics_process(delta):
	# Get input direction (returns -1 for up, 1 for down, 0 for neither)
	# "ui_up" and "ui_down" are built-in inputs mapped to Arrow Keys
	var direction = Input.get_axis("ui_up", "ui_down")
	
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = 0

	# move_and_slide() automatically handles movement using the velocity we set
	move_and_slide()
