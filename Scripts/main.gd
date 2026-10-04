extends Node

@export var player_scene: PackedScene
@onready var player: CharacterBody2D = $Player
@onready var timer: Timer = $SecondTimer
@onready var hud: CanvasLayer = $HUD
@onready var main_menu = $MainMenu
var map : Array[Node2D] = []

func _ready():
	GameManager.load_data()
	main_menu.update_record()
	

func restart_player():
	player.queue_free()
	player = player_scene.instantiate()
	add_child(player)
	player.position = $Marker2D.position
	player.died.connect(player_death)
	
func new_game():
	main_menu.hide()
	
	MapGenerator.delete_map(map)
	map = MapGenerator.load_map(self, GameManager.num_rooms)
	restart_player()
	reset_stats()
	timer.start()
	
	# updating hud
	hud.update_time(GameManager.current_time)
	
	await get_tree().create_timer(0.5).timeout
	hud.space_to_drift(3, 0.7)
	

func reset_stats():
	GameManager.current_time = 0
	GameManager.game_running = true

func stop_timer():
	timer.stop()

func player_death():
	GameManager.game_running = false
	stop_timer()
	await get_tree().create_timer(1.0).timeout
	hud.enter_to_restart()

func show_main_menu():
	player.dead = true
	main_menu.show()
	main_menu.update_record()

func win():
	if not player.drifting:
		player.drift()
	stop_timer()
	GameManager.game_running = false
	GameManager.update_record()
	hud.display_victory()

func _on_second_timer_timeout() -> void:
	GameManager.current_time += 1
	# update hud
	hud.update_time(GameManager.current_time)
	

func _on_main_menu_sound_toggled(toggled_on: Variant) -> void:
	var master_index = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(master_index, toggled_on)
