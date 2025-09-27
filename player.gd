extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction = Input.get_axis("left", "right")
	velocity.x = direction * SPEED if direction else move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()
	
	# Simple tuna win when pressing 'T' key
	if Input.is_action_just_pressed("ui_accept"):  # Enter/Space key
		print("You won a tuna! 🎣")
		get_tree().quit()  # Or whatever you want to happen
