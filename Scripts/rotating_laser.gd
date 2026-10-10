extends Node2D

@export var speed: float = 1.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	rotation += delta*speed
