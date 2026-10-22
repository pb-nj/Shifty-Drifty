extends Node

const num_rooms = 5# the number of LARGE rooms (a small room is 0.5 a large room)
var fastest_time = -1
var current_time = 0
var game_running = false
var is_utc = false # determines if the time is set to utc or computer time
var day_num: int


func _ready():
	print("Game Manager Loaded!")
	var date = Time.get_date_dict_from_system(is_utc)
	day_num = int(str(date["year"])+str(date["month"])+str(date["day"]))
	print("today is: " + str(day_num))


func you_win():
	get_tree().current_scene.win()

func update_record():
	if current_time <= fastest_time or fastest_time == -1:
		fastest_time = current_time
	save_data()

func load_data():
	var data : int
	if not FileAccess.file_exists("user://savegame.save"):
		data = -1
	else:
		var save_file = FileAccess.open("user://savegame.save", FileAccess.READ)
		var json_string = save_file.get_line()
		var json = JSON.new()
		json.parse(json_string)
		data = json.data
	
	fastest_time = data

	
func save_data():
	var data = fastest_time
	var json_string = JSON.stringify(data)
	var save_file = FileAccess.open("user://savegame.save", FileAccess.WRITE)
	save_file.store_line(json_string)
