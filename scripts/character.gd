extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0

func _physics_process(_delta: float) -> void:
	"""# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()"""
	move_player("l")




func move_player(_delta):
	
	velocity = Vector2.ZERO
	$AnimatedSprite2D.pause()
	
	if Input.is_action_pressed("ui_down"):
		velocity.y = SPEED 
		$AnimatedSprite2D.play("forward_walk")
	elif Input.is_action_pressed("ui_up"):
		velocity.y = SPEED * -1
		$AnimatedSprite2D.play("back_walk")
	elif Input.is_action_pressed("ui_left"):
		velocity.x = SPEED * -1
		$AnimatedSprite2D.play("left_walk")
	elif Input.is_action_pressed("ui_right"):
		velocity.x = SPEED
		$AnimatedSprite2D.play("right_walk")
		
	move_and_slide()
