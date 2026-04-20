extends CharacterBody2D

# Add this node to the "player" group in the Inspector (Node > Groups)
# so KillBox, Enemy, and Checkpoint can identify it.

const SPEED = 175.0
const JUMP_VELOCITY = -450.0

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get input direction: -1, 0, 1
	var direction := Input.get_axis("move_left", "move_right")

	# Flip the sprite
	if direction > 0:
		animated_sprite_2d.flip_h = true
	elif direction < 0:
		animated_sprite_2d.flip_h = false

	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.play("Idle")
		else:
			animated_sprite_2d.play("Run")
	else:
		animated_sprite_2d.play("Jump")

	# Apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func respawn() -> void:
	# Teleport to the last checkpoint (or level start if none activated yet)
	var spawn := CheckpointManager.get_checkpoint()
	if spawn == Vector2.ZERO:
		# Fallback: no checkpoint set yet — stay at the initial position.
		# You can change this to a fixed level-start position if preferred.
		return
	global_position = spawn
	velocity = Vector2.ZERO
