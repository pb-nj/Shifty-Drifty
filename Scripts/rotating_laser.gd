extends Node2D

@export var speed: float = 2.0
@export var firing_speed: float = 2.0
@export var bullet_speed: float = 100.0

func _ready():
	
	$Turret.firing_speed= firing_speed
	$Turret.bullet_velocity= bullet_speed
	$Turret._ready()
	
	$Turret2.firing_speed= firing_speed
	$Turret2.bullet_velocity= bullet_speed
	$Turret2._ready()
	
	$Turret3.firing_speed= firing_speed
	$Turret3.bullet_velocity= bullet_speed
	$Turret3._ready()
	
	$Turret4.firing_speed= firing_speed
	$Turret4.bullet_velocity= bullet_speed
	$Turret4._ready()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	rotation += delta*speed
