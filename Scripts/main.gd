extends Node

@export var player_scene: PackedScene
@export var win_sound: AudioStream
@export var you_lose_sound: AudioStream
@export var menu_music: AudioStream
@export var game_music: AudioStream
@export var daily_music: AudioStream


@onready var player: CharacterBody2D = $Player
@onready var timer: Timer = $SecondTimer
@onready var hud: CanvasLayer = $HUD
@onready var main_menu = $MainMenu
@onready var music = $Music
@onready var sound_effect = $GameOver

var map : Array[Node2D] = []

func _ready():
	GameManager.load_data()
	show_main_menu()
	

func restart_player():
	player.queue_free()
	player = player_scene.instantiate()
	add_child(player)
	player.position = $Marker2D.position
	player.died.connect(player_death)
	player.play_wind()
	
func new_game():
	await MapGenerator.delete_map(map)
	if GameManager.daily_mode:
		music.stream = daily_music
		map = MapGenerator.load_map(self, GameManager.num_rooms, GameManager.day_num) # call with seed
	else:
		music.stream = game_music
		map = MapGenerator.load_map(self, GameManager.num_rooms) # call without seed
	
	music.play()
	
	restart_player()
	reset_stats()
	timer.start()
	
	# updating hud
	hud.update_time(GameManager.current_time)
	
	main_menu.hide()
	
	await get_tree().create_timer(0.5).timeout
	hud.space_to_drift(3, 0.7)
	

func reset_stats():
	GameManager.current_time = 0
	GameManager.game_running = true

func stop_timer_music():
	timer.stop()
	music.stop()

func player_death():
	GameManager.game_running = false
	GameManager.save_data()
	stop_timer_music()
	sound_effect.volume_db = 0.0
	sound_effect.stream = you_lose_sound
	sound_effect.play()
	
	await get_tree().create_timer(1.0).timeout
	if not GameManager.game_running:
		hud.enter_to_restart()

func show_main_menu():
	player.dead = true
	main_menu.show()
	main_menu.update_record()
	
	music.stream = menu_music
	music.play()

func win():
	if not player.drifting:
		player.drift()
	stop_timer_music()
	sound_effect.volume_db = -14.0
	sound_effect.stream = win_sound
	sound_effect.play()
	
	GameManager.game_running = false
	GameManager.update_record()
	hud.display_victory()

func _on_second_timer_timeout() -> void:
	GameManager.current_time += 1
	# update hud
	hud.update_time(GameManager.current_time)
	
	
