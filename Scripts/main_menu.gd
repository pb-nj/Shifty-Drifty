extends CanvasLayer

signal start_pressed

func update_record():
	if GameManager.fastest_time == -1:
		$Label.text = "Fastest Normal Heist: None" 
	else:
		var mins = GameManager.fastest_time/60
		var secs = GameManager.fastest_time%60
		var secs_text = str(secs)
		if secs<10:
			secs_text = "0" + secs_text
		$Label.text = "Fastest Normal Heist: " +str(mins)+":"+secs_text 
	
	if GameManager.fastest_daily == -1:
		$Label2.text = "Fastest Daily Heist: None" 
	else:
		var mins = GameManager.fastest_daily/60
		var secs = GameManager.fastest_daily%60
		var secs_text = str(secs)
		if secs<10:
			secs_text = "0" + secs_text
		$Label2.text = "Fastest Daily Heist: " +str(mins)+":"+secs_text 
	
	var master_index = AudioServer.get_bus_index("Master")
	var is_mute = AudioServer.is_bus_mute(master_index)
	$Sound/CheckButton.button_pressed = not is_mute
	
	$Daily/IsDaily.button_pressed = GameManager.daily_mode
	



func _on_check_button_toggled(toggled_on: bool) -> void:
	var master_index = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(master_index, not toggled_on)
	GameManager.save_data()


func _on_is_daily_toggled(toggled_on: bool) -> void:
	GameManager.daily_mode = toggled_on
	GameManager.save_data()
