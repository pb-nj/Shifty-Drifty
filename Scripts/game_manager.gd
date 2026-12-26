extends Node

const num_rooms = 5# the number of LARGE rooms (a small room is 0.5 a large room)
var fastest_time = -1
var fastest_daily = -1
var current_time = 0
var game_running = false
var is_utc = false # determines if the time is set to utc or computer time
var day_num: int
var daily_mode: bool = false


func _ready():
	print("Game Manager Loaded!")
	var date = Time.get_date_dict_from_system(is_utc)
	day_num = int(str(date["year"])+str(date["month"])+str(date["day"]))
	print("today is: " + str(day_num))


func you_win():
	get_tree().current_scene.win()

func update_record():
	if not daily_mode:
		if current_time <= fastest_time or fastest_time == -1:
			fastest_time = current_time
	else:
		if current_time <= fastest_daily or fastest_daily == -1:
			fastest_daily = current_time
	save_data()

func load_data():
	var fastest_normal : int
	var fastest_day : int
	if not FileAccess.file_exists("user://savegame2.save"):
		fastest_normal = - 1
		fastest_day = -1
	else:
		var save_file = FileAccess.open("user://savegame2.save", FileAccess.READ)
		var json_string = save_file.get_line()
		fastest_normal = JSON.parse_string(json_string)
		json_string = save_file.get_line()
		fastest_day = JSON.parse_string(json_string)
		json_string = save_file.get_line()
		
		var music_is_muted = JSON.parse_string(json_string)
		var music_index = AudioServer.get_bus_index("Music")
		AudioServer.set_bus_mute(music_index, music_is_muted)
		
		json_string = save_file.get_line()
		var sfx_is_muted = JSON.parse_string(json_string)
		var sfx_index = AudioServer.get_bus_index("SFX")
		AudioServer.set_bus_mute(sfx_index, sfx_is_muted)
		
		json_string = save_file.get_line()
		daily_mode = JSON.parse_string(json_string)
		
	
	fastest_time = fastest_normal
	fastest_daily = fastest_day

	
func save_data():
	
	var save_file = FileAccess.open("user://savegame2.save", FileAccess.WRITE)
	var json_string = JSON.stringify(fastest_time)
	save_file.store_line(json_string)
	json_string = JSON.stringify(fastest_daily)
	save_file.store_line(json_string)
	
	var music_index = AudioServer.get_bus_index("Music")
	var music_is_mute = AudioServer.is_bus_mute(music_index)
	json_string = JSON.stringify(music_is_mute)
	save_file.store_line(json_string)
	
	var sfx_index = AudioServer.get_bus_index("SFX")
	var sfx_is_mute = AudioServer.is_bus_mute(sfx_index)
	json_string = JSON.stringify(sfx_is_mute)
	save_file.store_line(json_string)
	
	save_file.store_line(JSON.stringify(daily_mode))
