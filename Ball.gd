extends CharacterBody2D

# 1. SETUP VARIABLES
var base_speed = 600.0   # The starting speed (Slower start is better for ramping)
var current_speed = 600.0 # This one changes during the game
const MAX_SPEED = 2000.0  # The speed limit
const ACCELERATION = 1.05 # 5% faster per hit

var direction = Vector2.ZERO

func _ready():
	reset_ball()

func _physics_process(delta):
	# Move and check for collision
	var collision = move_and_collide(velocity * delta)
	
	if collision:
		# Standard Bounce
		velocity = velocity.bounce(collision.get_normal())
		
		# Play Sound
		get_parent().get_node("BounceSound").play()
		
		# --- NEW: SPEED UP LOGIC ---
		# Check if we hit a Paddle (Player or Enemy)
		# We don't want to speed up when hitting Walls
		var collider_name = collision.get_collider().name
		
		if collider_name == "Player" or collider_name == "Enemy":
			# Increase speed by 5%
			current_speed = current_speed * ACCELERATION
			
			# Don't let it go higher than MAX_SPEED
			current_speed = min(current_speed, MAX_SPEED)
			
			# Apply the new speed immediately
			velocity = velocity.normalized() * current_speed
			
			# Print to console so you can see it happening
			print("SPEED UP! New Speed: ", int(current_speed))
		
	# Check for Scoring
	if global_position.x < 0:
		get_parent()._on_enemy_scored()
	elif global_position.x > 1152: 
		get_parent()._on_player_scored()

func reset_ball():
	# 1. Stop moving
	velocity = Vector2.ZERO
	
	# 2. RESET SPEED (Important!)
	current_speed = base_speed
	
	# 3. Teleport to center
	global_position = Vector2(576, 324)
	
	# 4. Turn off physics briefly
	set_physics_process(false)
	
	await get_tree().create_timer(1.0).timeout
	
	# 5. Re-enable and start
	set_physics_process(true)
	start_ball()

func start_ball():
	var random_y = randf_range(-0.8, 0.8)
	var random_x = [-1, 1].pick_random()
	
	direction = Vector2(random_x, random_y).normalized()
	
	# USE CURRENT_SPEED instead of fixed speed
	velocity = direction * current_speed
