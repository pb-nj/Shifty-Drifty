extends CharacterBody2D

signal died

@export var death_sound: AudioStream
@export var wind_sound: AudioStream
@export var flap_sound: AudioStream

@onready var sound = $AudioStreamPlayer2D2
@onready var animation = $AnimatedSprite2D

const MAX_SPEED = 180.0
const X_ACCELERATION = 400.0
const FRICTION = 250
const DRIFT_ACCELERATION = Vector2(0, -910.0)
const MAX_DRIFT_VELOCITY = Vector2(-50,50)
const MAX_UPPER_VELOCITY = Vector2(-100.0,-80.0)
var wind_velocity = Vector2.ZERO
var drifting = false
var dead = false

func _ready():
	animation.animation = "diving"
	animation.play()

func die():
	sound.volume_db = 0.0
	sound.stream = death_sound
	sound.play()
	
	animation.play("die")
	
	dead = true
	velocity = Vector2(0.0,-200.0)
	$CollisionShape2D.queue_free()
	$Camera2D.limit_bottom = position.y + 250.0
	$Camera2D.limit_right = position.x + 450.0
	$Camera2D.limit_left = position.x - 450.0
	$Camera2D.limit_top = position.y - 250.0
	died.emit()

func drift():
	if drifting:
		animation.play("dive")
		drifting = not drifting
		$Sprite2D.set("modulate", Color(1.0, 0.0, 0.0, 1.0))
		play_wind()
		await animation.animation_finished
		if animation.animation == "dive" and animation.frame_progress == 1.0:
			animation.play("diving")
	else:
		animation.play("drift")
		drifting = not drifting
		$Sprite2D.set("modulate", Color(1.0, 1.0, 1.0, 1.0))
		sound.volume_db = -7.0
		sound.stream = flap_sound
		sound.play(0.3)
		
		
	

func play_wind():
	sound.stream = wind_sound
	sound.volume_db = 0.0
	sound.play(0.5)

func _physics_process(delta: float) -> void:
	if dead:
		velocity += get_gravity() * delta
	elif is_on_floor():
		die()
	else:
		# Add the gravity.
		
		# Get the input direction and handle the movement/deceleration.
		var direction := Input.get_axis("left", "right")
		
		# flip sprite:
		if direction == -1:
			animation.flip_h = true
		if direction == 1:
			animation.flip_h = false
			
		
		# if moving
		if direction == -1 and not velocity.x < -MAX_SPEED:
			
			velocity.x += direction * delta * X_ACCELERATION
		elif direction == 1 and not velocity.x > MAX_SPEED:
			velocity.x += direction * delta * X_ACCELERATION
		
		if true:
			if drifting:
				
				velocity += (get_gravity() + DRIFT_ACCELERATION) * delta
				velocity -= wind_velocity*delta # subtract bc it's the opposite of where the wind is going
				
				if wind_velocity == Vector2.ZERO or abs(wind_velocity.y) < abs(wind_velocity.x): # if drifting but not in wind gravity
					velocity.y = clamp(velocity.y, MAX_UPPER_VELOCITY.y, MAX_DRIFT_VELOCITY.y)
				
				# if in wind has a larger y component prevent slow movement in direction
				elif abs(wind_velocity.y) > abs(wind_velocity.x):
					if velocity.y > 0 and wind_velocity.y > 0: # about 100 wind velocity
						velocity.y -= get_gravity().y * delta
						

			else:
				velocity += get_gravity() * delta * 0.7
				velocity.y = clamp(velocity.y, MAX_UPPER_VELOCITY.y*3, - MAX_UPPER_VELOCITY.y*3)

		# Handle drift.
		if Input.is_action_just_pressed("drift"):
			drift()
		
		# clamps movement
		
		# if in wind do NEITHER of these things
		if abs(wind_velocity.x) < 20 :
			if direction: # if moving clamp 
				velocity.x = clamp(velocity.x, -MAX_SPEED, MAX_SPEED)
			else: # if not moving decelerate
				velocity.x = move_toward(velocity.x, 0, FRICTION*delta)

	move_and_slide()

#func _unhandled_input(event: InputEvent) -> void:
#	if Input.is_action_just_pressed("drift") and not dead:
#		drift()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not dead:
		die()
