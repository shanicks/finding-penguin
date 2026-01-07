extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -400.0

var animated: AnimatedSprite2D
func _ready():
	animated = $AnimatedSprite2D
	

@export var frozen = false
func _physics_process(delta: float) -> void:
	if frozen:
		velocity = Vector2.ZERO
		animated.play("idle")
		move_and_slide()
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated.play("jump")

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	#print_line("Message", direction);
	if direction:
		velocity.x = direction * SPEED
		if direction > 0:
			animated.flip_h = false
		else:
			animated.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# Animation State Machine
	if not is_on_floor():
		animated.play("jump")
	elif direction != 0:
		animated.play("walk")
	else:
		animated.play("idle")
		
	move_and_slide()
