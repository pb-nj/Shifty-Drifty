extends CanvasLayer

signal restart
signal main_menu

@onready var timer = $Time
@onready var instructions = $PressSpace
@onready var menu = $PressM
@onready var victory_text = $Victorytext
@onready var image = $TextureRect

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
	
	if GameManager.game_running:
		instructions.hide()
	else:
		instructions.show()

func enter_to_restart() -> void:
	instructions.text = "Press [enter] to Restart"
	menu.text = "Press [m] for Main Menu"
	instructions.show()
	menu.show()
	
	print("showing instructions")

func display_victory():
	var time = GameManager.current_time
	var mins = time/60
	var secs = time%60
	var secs_text = str(secs)
	if secs < 10:
		secs_text = "0" + secs_text
	
	var time_str = str(mins)+":"+secs_text
	
	var mode = "normal heist"
	if GameManager.daily_mode:
		mode = "daily heist"
	
	victory_text.text = "YOU'VE SUCCESSFULLY STOLEN THE GOLDEN ACORN IN: "+time_str + " (" +mode+")"
	victory_text.show()
	image.show()
	enter_to_restart()
	

func _input(event):
	if not GameManager.game_running:

		if event.is_action_pressed("start"):
			
			restart.emit()
			print("restarting")
				
			menu.hide()
			instructions.hide()
			victory_text.hide()
			image.hide()
			
		elif event.is_action_pressed("main_menu"):
			print("main menu")
			main_menu.emit()
			
			menu.hide()
			instructions.hide()
			victory_text.hide()
			image.hide()

	
