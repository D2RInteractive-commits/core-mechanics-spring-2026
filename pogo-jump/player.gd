extends CharacterBody2D

const GRAVITY = 900.0
const BOUNCE_VELOCITY = -650.0
const SPEED = 250.0

func _physics_process(delta):
	var direction = Input.get_axis("ui_left","ui_right")
	velocity.x = direction * SPEED
	
	# 1. Apply gravity
	velocity.y += GRAVITY * delta

	# 2. Move
	move_and_slide()

	# 3. Bounce AFTER movement resolution
	if is_on_floor():
		velocity.y = BOUNCE_VELOCITY
