extends CanvasLayer

signal start_pressed

func update_record():
	if GameManager.fastest_time == -1:
		$Label.text = "Best Time: None" 
	else:
		var mins = GameManager.fastest_time/60
		var secs = GameManager.fastest_time%60
		var secs_text = str(secs)
		if secs<10:
			secs_text = "0" + secs_text
		$Label.text = "Best Time: " +str(mins)+":"+secs_text 
	
	if GameManager.fastest_daily == -1:
		$Label2.text = "Best Daily Time: None" 
	else:
		var mins = GameManager.fastest_daily/60
		var secs = GameManager.fastest_daily%60
		var secs_text = str(secs)
		if secs<10:
			secs_text = "0" + secs_text
		$Label2.text = "Best Daily Time: " +str(mins)+":"+secs_text 
	
	var music_index = AudioServer.get_bus_index("Music")
	var music_is_mute = AudioServer.is_bus_mute(music_index)
	$Music.button_pressed = not music_is_mute
	
	var sfx_index = AudioServer.get_bus_index("SFX")
	var sfx_is_mute = AudioServer.is_bus_mute(sfx_index)
	$SFX.button_pressed = not sfx_is_mute
	
	$Panel/VBoxContainer/IsDaily.button_pressed = GameManager.daily_mode
	



func _on_music_toggled(toggled_on: bool) -> void:
	var music_index = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_mute(music_index, not toggled_on)
	GameManager.save_data()
	



func _on_is_daily_toggled(toggled_on: bool) -> void:
	GameManager.daily_mode = toggled_on
	GameManager.save_data()


func _on_sfx_toggled(toggled_on: bool) -> void:
	var sfx_index = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_mute(sfx_index, not toggled_on)
	GameManager.save_data()
