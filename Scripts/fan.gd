extends StaticBody2D

@export var strength = 200.0
@export var size = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_wind_zone_body_entered(body: Node2D) -> void:
	print("entered adding velocity")
	body.wind_velocity += Vector2(-sin(rotation), cos(rotation)) * strength


func _on_wind_zone_body_exited(body: Node2D) -> void:
	print("exited removing velocity")
	body.wind_velocity -= Vector2(-sin(rotation), cos(rotation)) * strength
