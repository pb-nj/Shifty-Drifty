extends Node

var map_data = load("res://map_data.tres")

var rng = RandomNumberGenerator.new()


var starting_room = map_data.starting_room
var final_room = map_data.final_room
var small_rooms = map_data.small_rooms
var large_rooms = map_data.large_rooms

func ready():
	print("Map generator Loaded!")

func load_map(parent: Node, num_rooms: int, seed = "false") -> Array[Node2D]:
	var generated_big_room = false
	
	if typeof(seed) == 2:
		rng.seed = seed
	else:
		rng.randomize()
		
		
	var scenes: Array[Node2D] = []
	var coords = Vector2(0,0)
	
	# adding starting scene
	var start = starting_room.instantiate()
	start.position = coords*16
	coords += Vector2(start.exit_x, start.height)
	
	scenes.append(start)
	parent.add_child(start)
	
	var old_scene = starting_room
	
	# multiply by 16 for real positions
	for i in range(num_rooms):
		if GameManager.daily_mode and not generated_big_room and rng.randi_range(1,20) == 1:    
			# generate large
			# instantiate a scene
			var new_scene = large_rooms[rng.randi_range(0,len(large_rooms)-1)]
			old_scene = new_scene
			
			var room = new_scene.instantiate()
			
			# update coordanites
			room.position = Vector2((coords.x - room.entrance_x), coords.y)*16
			# add it to the parent
			parent.add_child(room)
			
			# add it to scenes
			scenes.append(room)
			
			# update coords
			coords += Vector2(room.exit_x - room.entrance_x, room.height+1)
			
			generated_big_room = true
			
		else:
			# generate small
			# instantiate a scene
			for j in range(2):
				var new_scene = small_rooms[rng.randi_range(0,len(small_rooms)-1)]
				while new_scene == old_scene:
					new_scene = small_rooms[rng.randi_range(0,len(small_rooms)-1)]
				old_scene = new_scene
				
				var room = new_scene.instantiate()
				
				# update coordanites
				room.position = Vector2((coords.x - room.entrance_x), coords.y)*16
				# add it to the parent
				parent.add_child(room)
				
				# add it to scenes
				scenes.append(room)
				
				# update coords
				coords += Vector2(room.exit_x - room.entrance_x, room.height)
			
		
		
		
	
	var end = final_room.instantiate()
	end.position = Vector2((coords.x - end.entrance_x), coords.y)*16
	scenes.append(end)
	parent.add_child(end)
	
	return scenes

#func generate_room(list_of_rooms: Array[PackedScene], room_array: Array[Node2D], root: Node, coords: Vector2) -> Vector2:
	

func delete_map(map: Array[Node2D]) -> void:
	for node in map:
		node.queue_free()
		
	get_tree().call_group("projectile","queue_free")
	print("deleted")
