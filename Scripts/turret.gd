extends StaticBody2D

@export var bullet_scene: PackedScene
@export var firing_speed : float = 1.0 
@export var bullet_velocity : float = 100.0
@export var delay: float = 0.0

@onready var sprite = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = firing_speed
	await get_tree().create_timer(delay).timeout
	$Timer.start()
	


func _on_timer_timeout() -> void:
	sprite.play("shoot")
	await sprite.frame_changed
	var bullet = bullet_scene.instantiate()
	bullet.global_position = global_position -Vector2(-sin(global_rotation), cos(global_rotation))*10
	bullet.rotation = global_rotation
	bullet.velocity = -Vector2(-sin(global_rotation), cos(global_rotation)) * bullet_velocity
	get_tree().root.add_child(bullet)
	
