extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -400.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# PLAY BACKGROUND MUSIC WHEN THE GAME STARTS
func _ready():
	get_tree().get_first_node_in_group("BackgroundMusic").play()
	
func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle flap.
	if Input.is_action_just_pressed("ui_accept") || Input.is_action_just_pressed("ui_fly"):
		velocity.y = JUMP_VELOCITY
		get_tree().get_first_node_in_group("FlapSound").play()

	move_and_slide()
	
	# GAME OVER WHEN THE PLAYER GOES TOO FAR UP AND DOWN
	if global_position.y < 0:
		get_tree().paused = true
		get_tree().get_first_node_in_group("GameOverScreen").visible = true
		get_tree().get_first_node_in_group("Lose").play()
	elif global_position.y > 650:
		get_tree().paused = true
		get_tree().get_first_node_in_group("GameOverScreen").visible = true
		get_tree().get_first_node_in_group("Lose").play()
