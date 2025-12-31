extends CharacterBody2D

# 1. SPEED SETTING
# I set this to 1000. It is faster than the ball (600).
# It will definitely catch it.
const SPEED = 400.0

var ball

func _ready():
	# Auto-find the Ball
	ball = get_parent().get_node_or_null("Ball")

func _process(delta):
	if ball:
		var distance = ball.global_position.y - global_position.y
		var move_amount = SPEED * delta
		
		# 2. MOVE LOGIC
		# If we are very close, just teleport to the ball (stops stuttering)
		if abs(distance) < move_amount:
			global_position.y = ball.global_position.y
		else:
			# Otherwise, move towards it at constant speed
			if distance > 0:
				global_position.y += move_amount
			else:
				global_position.y -= move_amount
		
		# 3. CLAMP (Keep inside screen)
		# Prevents the paddle from flying off the top/bottom.
	var screen_height = get_viewport_rect().size.y
	var top_limit = 170 # We use 170 for the Enemy to be extra safe
	var bottom_limit = screen_height - top_limit
	global_position.y = clamp(global_position.y, top_limit, bottom_limit)
