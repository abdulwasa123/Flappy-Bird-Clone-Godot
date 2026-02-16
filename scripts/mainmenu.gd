extends Control

# OPEN THE LEVEL SELECT SCENE WHEN I CLICK ON THE PLAY BUTTON ON THE MAINMENU
func _on_button_pressed():
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
