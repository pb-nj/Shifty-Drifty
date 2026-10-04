extends Node

const num_rooms = 10 # the number of LARGE rooms (a small room is 0.5 a large room)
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
	get_tree().root.win()
