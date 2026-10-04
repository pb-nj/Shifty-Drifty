extends StaticBody2D

@export var bullet_scene: PackedScene
@export var firing_speed : float = 1.0 
@export var bullet_velocity : float = 100.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = firing_speed
	$Timer.start()


func _on_timer_timeout() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.global_position = global_position
	bullet.rotation = rotation
	bullet.velocity = -Vector2(-sin(rotation), cos(rotation)) * bullet_velocity
	get_tree().root.add_child(bullet)
