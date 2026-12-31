extends CharacterBody2D

@onready var lisa_left_sprite: Sprite2D = $LisaLeftSprite

const SPEED = 10.0
const JUMP_VELOCITY = -400.0


func _physics_process(_delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
	#	velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	#	velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction : Vector2 = Vector2(Input.get_axis("left", "right"), Input.get_axis("up", "down")).normalized()
	if direction:
		velocity = direction * SPEED
	else:
		velocity = Vector2.ZERO

	if velocity.x > 0:
		lisa_left_sprite.flip_h = true
	elif velocity.x < 0:
		lisa_left_sprite.flip_h = false
	move_and_slide()
