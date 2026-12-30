extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D



# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_body_entered(body: CharacterBody2D) -> void:
	if body.velocity.x > 1400 or body.velocity.x < -1400 or body.velocity.y > 1400 or body.velocity.y < -1400:
		animated_sprite_2d.frame = 0
		animated_sprite_2d.play("CrateBreaking")
		timer.start(.9)
		collision_shape_2d.queue_free()
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	queue_free()
	pass # Replace with function body.


func _on_ready() -> void:
	animated_sprite_2d.frame = 0
	pass # Replace with function body.
