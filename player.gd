extends CharacterBody2D

const JUMP_FORCE = -1000.0
const GRAVITY = 2000.0

var initial_x: float

func _ready():
	initial_x = position.x   

func _physics_process(delta):
	
	velocity.y += GRAVITY * delta

	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE

	move_and_slide()

	
	if position.x != initial_x:
		get_tree().paused = true 
		print("Game stopped: X changed")
		$"../Enemy" .gameover
		
		
		 
