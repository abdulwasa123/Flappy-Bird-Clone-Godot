extends "res://scripts/level1.gd"

@onready var tubes2 : PackedScene = preload("res://scenes/pipes3.tscn")

# SPAWN NEW PIPES INTO THE LEVEL SCENE
func _on_timer_timeout():
	var tubesInstance = tubes2.instantiate()
	tubesInstance.position.x = 1152
	tubesInstance.position.y = randf_range(100,550)
	add_child(tubesInstance)
	$Timer.start()
	
func _on_continue_icon_pressed():
	Global.player_score = 0
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/level4.tscn")
