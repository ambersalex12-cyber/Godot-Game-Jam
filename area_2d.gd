extends Area2D

@onready var animatable_body_2d: AnimatedSprite2D = $AnimatableBody2D
@onready var timer: Timer = $Timer
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		if body.velocity.length() > 1400 or body.velocity.length() < -1400:
			animatable_body_2d.play("Cratebreak")
			animatable_body_2d.frame = 0
			timer.start(1.5)
			collision_shape_2d.queue_free()
	pass # Replace with function body.


func _on_timer_timeout() -> void:
	queue_free()
	pass # Replace with function body.


func _on_ready() -> void:
	animatable_body_2d.frame = 0
	pass # Replace with function body.
