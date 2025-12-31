extends Node2D

# 1. Variables
var confetti_scene = preload("res://confetti.tscn")
var player_score = 0
var enemy_score = 0
const WINNING_SCORE = 5

func _ready():
	update_score_ui()
	# Ensure the Game Over screen is hidden at start
	$CanvasLayer/GameOverScreen.visible = false
	# Ensure Pause Menu is hidden
	if has_node("CanvasLayer/PauseMenu"):
		$CanvasLayer/PauseMenu.visible = false

func _process(delta):
	# Toggle pause when ESC is pressed
	if Input.is_action_just_pressed("ui_cancel"): # "ui_cancel" is ESC by default
		toggle_pause()

# --- SCORING LOGIC ---

func _on_enemy_scored():
	enemy_score += 1
	update_score_ui()
	$ScoreSound.play()
	check_winner()

func _on_player_scored():
	player_score += 1
	update_score_ui()
	$ScoreSound.play()
	check_winner()

func check_winner():
	if player_score >= WINNING_SCORE or enemy_score >= WINNING_SCORE:
		# 1. Stop the game physics
		$Ball.velocity = Vector2.ZERO
		$Ball.set_physics_process(false)
		$CanvasLayer/GameOverScreen.visible = true
		
		# 2. DECIDE WINNER
		if player_score > enemy_score:
			# --- PLAYER WINS ---
			$CanvasLayer/GameOverScreen/Message.text = "YOU WIN!"
			$CanvasLayer/GameOverScreen/Message.modulate = Color.GREEN
			$WinSound.play()
			
			# CELEBRATION! (Only Player gets confetti)
			spawn_confetti(Vector2(576, 300))
			
		else:
			# --- ENEMY WINS ---
			$CanvasLayer/GameOverScreen/Message.text = "GAME OVER"
			$CanvasLayer/GameOverScreen/Message.modulate = Color.RED
			$LoseSound.play()
			
	else:
		# 3. Nobody won yet, continue game
		$Ball.reset_ball()

func spawn_confetti(pos):
	var instance = confetti_scene.instantiate()
	instance.position = pos
	add_child(instance)

func update_score_ui():
	$CanvasLayer/PlayerScore.text = str(player_score)
	$CanvasLayer/EnemyScore.text = str(enemy_score)

# --- UI BUTTONS ---

func _on_restart_button_pressed():
	# Reset scores
	player_score = 0
	enemy_score = 0
	update_score_ui()
	
	# Hide the menu
	$CanvasLayer/GameOverScreen.visible = false
	
	# Wake up the ball
	$Ball.set_physics_process(true)
	$Ball.reset_ball()

func _on_resume_button_pressed():
	toggle_pause() # Just unpause

func _on_menu_button_pressed():
	get_tree().paused = false # IMPORTANT: Unpause before leaving!
	get_tree().change_scene_to_file("res://menu.tscn")

func _on_quit_button_pressed():
	get_tree().quit()

# --- PAUSE LOGIC ---

func toggle_pause():
# 1. Flip the state (If true, make false. If false, make true)
	get_tree().paused = not get_tree().paused

	# 2. Show/Hide menu based on the NEW state
	$CanvasLayer/PauseMenu.visible = get_tree().paused
