extends CanvasLayer

signal restart

@onready var timer = $Time
@onready var instructions = $PressSpace

func update_time(time: int) -> void:
	var mins = time/60
	var secs = time%60
	var secs_text = str(secs)
	if secs < 10:
		secs_text = "0" + secs_text
	
	timer.text = str(mins)+":"+secs_text

func space_to_drift(flicker: int, time: float) -> void:
	instructions.text = "Press [space] to Drift"
	
	instructions.show()
	for i in range(flicker*2):
		await get_tree().create_timer(time).timeout
		instructions.visible = not instructions.visible 
	instructions.hide()

func enter_to_restart() -> void:
	instructions.text = "Press [enter] to Restart"
	instructions.show()

func _process(delta):
	if not GameManager.game_running:
		if Input.is_action_just_pressed("start"):
			restart.emit()
			
			instructions.hide()
