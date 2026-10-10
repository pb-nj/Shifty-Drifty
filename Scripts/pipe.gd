extends StaticBody2D


@export var squirrel_scene: PackedScene
@export var squirrel_velocity : float = 200.0
@export var squirrel_gravity: float = 0.2

var shot = false

func shoot_squirrel() -> void:
	var squirrel = squirrel_scene.instantiate()
	squirrel.global_position = global_position + 10*-Vector2(-sin(rotation), cos(rotation))
	#squirrel.rotation = rotation
	squirrel.set_gravity(squirrel_gravity)
	#print("SQUIRREL SHOT WITH GRAVITY")
	#print(squirrel_gravity)
	squirrel.shoot(-Vector2(-sin(rotation), cos(rotation)) * squirrel_velocity)
	get_tree().root.add_child(squirrel)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not shot:
		shoot_squirrel()
		shot = true
