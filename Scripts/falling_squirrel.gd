extends RigidBody2D

@export var squirrels: Array[Texture2D]

@onready var sprite = $Sprite2D

var dead = false

func _ready():
	sprite.texture = squirrels.pick_random()

func set_gravity(new_gravity: float) -> void:
	gravity_scale = new_gravity
	#print("changed gravity to")
	#print(new_gravity)
	#print(gravity_scale)
		

func shoot(force: Vector2):
	await $Sprite2D.ready
	
	if force.x < 0:
		$Sprite2D.flip_h = true
	apply_central_impulse(force)
	

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("turret") and not dead:
		dead = true
		gravity_scale *= 4
		linear_velocity = Vector2(0.0, -100)
		$CollisionShape2D.queue_free()
		await get_tree().create_timer(5.0).timeout
		queue_free()
	
