extends Control

func _on_play_button_pressed():
	# Load the actual game scene
	# Make sure your game scene is named "main.tscn"
	get_tree().change_scene_to_file("res://menu2.tscn")

func _on_quit_button_pressed():
	# Close the game window
	get_tree().quit()


func _on_back_button_pressed():
	get_tree().change_scene_to_file("res://menu.tscn")


func _on_single_player_button_pressed():
	get_tree().change_scene_to_file("res://main.tscn")

func _on_player_button_pressed():
	get_tree().change_scene_to_file("res://TwoPlayer.tscn")
