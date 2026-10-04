extends Area2D



func _on_body_entered(body: Node2D) -> void:
	GameManager.you_win()
	queue_free()
