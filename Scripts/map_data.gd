class_name map_data

extends Resource

@export var starting_room: PackedScene
@export var final_room: PackedScene
@export var small_rooms: Array[PackedScene]
@export var large_rooms: Array[PackedScene]

func _ready():
	print("Map data loaded!")
