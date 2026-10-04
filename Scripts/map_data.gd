class_name map_data

extends Resource

@export var starting_room: PackedScene
@export var final_room: PackedScene
@export var rooms: Array[PackedScene]

func _ready():
	print("Map data loaded!")
