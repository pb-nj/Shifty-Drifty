extends RigidBody2D

var dead = false

func shoot(force: Vector2):
	apply_central_impulse(force)

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("turret") and not dead:
		dead = true
		gravity_scale = 0.8
		linear_velocity = Vector2(0.0, -100)
		$CollisionShape2D.queue_free()
		await get_tree().create_timer(5.0).timeout
		queue_free()
	
