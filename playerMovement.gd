extends CharacterBody2D


const playerWalkSpeed = 250.0
const playerDashSpeed = 1500.0

var playerSpeed = playerWalkSpeed
var canDash = true

func _physics_process(delta: float) -> void:
	var directionX := Input.get_axis("move_left", "move_right")
	var directionY := Input.get_axis("move_up", "move_down")
	if directionX:
		velocity.x = directionX * playerSpeed
	else:
		velocity.x = move_toward(velocity.x, 0, playerSpeed)
	if directionY:
		velocity.y = directionY * playerSpeed
	else:
		velocity.y = move_toward(velocity.y, 0, playerSpeed)
	
	if Input.is_action_just_pressed("move_dash") and canDash:
		playerSpeed = playerDashSpeed
		canDash = false
		await get_tree().create_timer(0.3).timeout
		playerSpeed = playerWalkSpeed
		canDashReset(1)
	move_and_slide()
func canDashReset(delta: float) -> void:
	await get_tree().create_timer(5.0).timeout
	canDash = true
