extends CanvasLayer

signal start_pressed
signal sound_toggled(toggled_on)

func update_record():
	if GameManager.fastest_time == -1:
		$Label.text = "Fastest Heist: None" 
	else:
		var mins = GameManager.fastest_time/60
		var secs = GameManager.fastest_time%60
		var secs_text = str(secs)
		if secs<10:
			secs_text = "0" + secs_text
		$Label.text = "Fastest Heist: " +str(mins)+":"+secs_text 
	

func _on_button_pressed() -> void:
	start_pressed.emit()


func _on_check_button_toggled(toggled_on: bool) -> void:
	sound_toggled.emit(not toggled_on)
