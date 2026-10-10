extends CanvasLayer

signal restart
signal main_menu

@onready var timer = $Time
@onready var instructions = $PressSpace
@onready var victory_text = $Victorytext
@onready var image = $TextureRect
var won = false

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

func display_victory():
	image.show()
	var time = GameManager.current_time
	var mins = time/60
	var secs = time%60
	var secs_text = str(secs)
	if secs < 10:
		secs_text = "0" + secs_text
	
	var time_str = str(mins)+":"+secs_text
	
	victory_text.text = "YOU'VE SUCCESSFULLY STOLEN THE GOLDEN ACORN IN: "+time_str
	victory_text.show()
	
	instructions.text = "Press [enter] for Main Menu"
	instructions.show()
	
	won = true

func _input(event):
	if not GameManager.game_running:

		if event.is_action_pressed("start"):
			if not won:
				restart.emit()
				print("restarting")
			else:
				print("main menu")
				main_menu.emit()
				won = false
			instructions.hide()
			victory_text.hide()
			image.hide()

	
