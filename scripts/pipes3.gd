extends Node2D

var speed : float = 250

const WINNING_SCORE = 15

# Called when the node enters the scene tree for the first time.
func _ready():
	update_score_ui()
	
	# SET PROGRESS BAR MAXVALUE TO THE WINNING SCORE 
	get_tree().get_first_node_in_group("ProgressBar").max_value = WINNING_SCORE

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.x -= speed * delta

# Lose
func _on_area_2d_body_entered(_body):
	get_tree().paused = true
	get_tree().get_first_node_in_group("GameOverScreen").visible = true
	Global.player_score = 0
	get_parent().get_node("LoseSound").play()

# Update Score
func _on_notice_area_body_entered(_body):
	Global.player_score +=1
	update_score_ui()
	checkWinner()
	get_parent().get_node("ScoreSound").play()
	get_tree().get_first_node_in_group("ProgressBar").value = Global.player_score

# Check Win
func checkWinner():
	if Global.player_score >= WINNING_SCORE :
		get_tree().paused = true
		get_tree().get_first_node_in_group("WinScreen").visible = true
		get_parent().get_node("WinSound").play()
		

func update_score_ui():
	get_tree().get_first_node_in_group("ScoreLabel").text = str(Global.player_score)
