extends Node2D

@onready var tubes : PackedScene = preload("res://scenes/pipes.tscn")

# IMPLEMENT TIME COUNT IN LEVEL
@onready var time_label = $CanvasLayer/LevelTime

var time_elapsed = 0.0

func _process(delta):
	time_elapsed += delta

	var minutes = floor(time_elapsed / 60)
	var seconds  = int(time_elapsed) % 60
	
	time_label.text = "%02d:%02d" % [minutes, seconds]	
	
# SPAWN NEW PIPES INTO THE LEVEL SCENE
func _on_timer_timeout():
	var tubesInstance = tubes.instantiate()
	tubesInstance.position.x = 1152
	tubesInstance.position.y = randf_range(100,550)
	add_child(tubesInstance)
	$Timer.start()

func _on_restart_icon_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()
	Global.player_score = 0

func _on_level_select_icon_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")

func _on_continue_icon_pressed():
	Global.player_score = 0
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/level2.tscn")
