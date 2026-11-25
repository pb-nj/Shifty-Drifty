extends Area2D

var velocity = Vector2.ZERO

func _ready():
	pass
	#await get_tree().create_timer(20.0).timeout
	#queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	position += velocity*delta
	

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("turret"):
		
		queue_free()
		
	
