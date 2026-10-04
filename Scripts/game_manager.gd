extends Node

const num_rooms = 0 # the number of LARGE rooms (a small room is 0.5 a large room)
var fastest_time = -1
var current_time = 0
var game_running = false

func _ready():
	print("Game Manager Loaded!")

func save_data():
	pass

func load_data():
	pass

func you_win():
	get_tree().current_scene.win()

func update_record():
	if current_time <= fastest_time or fastest_time == -1:
		fastest_time = current_time
	save_data()
