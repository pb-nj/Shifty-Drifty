extends StaticBody2D


@export var squirrel_scene: PackedScene
@export var squirrel_velocity : float = 200.0

var shot = false


func shoot_squirrel() -> void:
	var squirrel = squirrel_scene.instantiate()
	squirrel.global_position = global_position
	squirrel.rotation = rotation
	squirrel.shoot(-Vector2(-sin(rotation), cos(rotation)) * squirrel_velocity)
	get_tree().root.add_child(squirrel)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not shot:
		shoot_squirrel()
		shot = true
