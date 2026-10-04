extends Node

var map_data = load("res://map_data.tres")

var starting_room = map_data.starting_room
var final_room = map_data.final_room
var rooms = map_data.rooms

func ready():
	print("Map generator Loaded!")

func load_map(parent: Node, num_rooms: int) -> Array[Node2D]:
	var scenes: Array[Node2D] = []
	var y_component = 0
	var x_component = 0
	
	# adding starting scene
	var start = starting_room.instantiate()
	start.position = Vector2(x_component * 16, y_component*16)
	y_component += start.height
	x_component += start.exit_x
	scenes.append(start)
	parent.add_child(start)
	
	var old_scene = starting_room
	# multiply by 16 for real positions
	for i in range(num_rooms):
	
		# instantiate a scene
		var new_scene = rooms.pick_random()
		while new_scene == old_scene:
			new_scene = rooms.pick_random()
		old_scene = new_scene
		
		var room = new_scene.instantiate()
		
		# update coordanites
		room.position = Vector2((x_component - room.entrance_x) * 16, y_component*16)
		# add it to the parent
		parent.add_child(room)
		
		# add it to scenes
		scenes.append(room)
		
		# update coords
		y_component += room.height
		x_component += room.exit_x - room.entrance_x
		
		# generate 2 rooms if it's not a large room
		if not room.large:
			
			# instantiate a scene
			new_scene = rooms.pick_random()
			var temp = new_scene.instantiate()
			while new_scene == old_scene or temp.large:
				temp.queue_free()
				new_scene = rooms.pick_random()
				temp = new_scene.instantiate()
			old_scene = new_scene
			
			temp.queue_free()
			
			room = new_scene.instantiate()
			
			# update coordanites
			room.position = Vector2((x_component - room.entrance_x) * 16, y_component*16)
			# add it to the parent
			parent.add_child(room)
			
			# add it to scenes
			scenes.append(room)
			
			# update coords
			y_component += room.height
			x_component += room.exit_x - room.entrance_x
			
		
	
	var end = final_room.instantiate()
	end.position = Vector2((x_component - end.entrance_x) * 16, y_component*16)
	scenes.append(end)
	parent.add_child(end)
	
	return scenes

func delete_map(map: Array[Node2D]) -> void:
	for node in map:
		node.queue_free()
