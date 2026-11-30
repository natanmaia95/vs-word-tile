extends Control

const SOLO_RESULTS_PACKED : PackedScene = preload("res://objects/screens/results/solo_result_screen.tscn")

@export var game:ScrabbleGame
@onready var player_board: GridContainer = $HBoxContainer/VBoxContainer/PanelContainer/GridContainer
@onready var shuffle_button:TextureButton = find_child("ShuffleButton")
@onready var remove_tiles_button:TextureButton = find_child("RemoveTilesButton")
@onready var hand_container:HBoxContainer = find_child("HandContainer")
@onready var score_label:Label = find_child("Score")
@onready var time_label:Label = find_child("GameTimeLabel")
@onready var tiles_label:Label = find_child("TilesLeft")
@onready var game_time:Timer = find_child("GameTimer")
@onready var discard:Control = find_child("Discard")
var time_left:int = 60*3 # 5 minute timer. Should this be in game? Maybe, I donno.

func _ready() -> void:
	game = ScrabbleGame.new()
	#time_left = 15
	
	%EndContainer.visible = false
	game.initialize()
	hand_container.hand = game.hand
	player_board.game = game
	game.board.set_starting_word(game.distro)
	shuffle_button.pressed.connect(func() -> void:
		game.hand.shuffle()
	)
	remove_tiles_button.pressed.connect(func() -> void:
		var temp_tiles:Dictionary[Vector2i, Tile] = game.board.get_temporary_tiles()
		var emptied_tiles:Dictionary[Vector2i, Tile]
		for coord:Vector2i in temp_tiles.keys():
			emptied_tiles[coord] = null
		game.board.set_tiles(emptied_tiles)
		game.hand.add_bulk(temp_tiles.values())
	)
	game.score_updated.connect(func(score:int) -> void:
		score_label.text = "Score\n%d" % score
	)
	game_time.start()
	game_time.timeout.connect(func() -> void:
		time_left -= 1
		@warning_ignore("integer_division")
		time_label.text = "Time\n%02d:%02d" % [time_left / 60, time_left % 60]
		if time_left <= 0:
			game_time.stop()
			end_game()
	)
	game.bag.changed.connect(update_tile_count)
	update_tile_count()
	discard.discarded.connect(func(tile:Tile) -> void:
		game.discards += tile.points
	)
	discard.done.connect(func() -> void:
		game.draw_tiles()
	)

func update_tile_count() -> void:
	tiles_label.text = "Tiles\n%03d" % [game.bag.get_tile_count()]

func end_game() -> void:
	%EndContainer.visible = true
	%EndContainer.get_node("EndAnimPlayer").play("end")
	await get_tree().create_timer(1.5).timeout
	Main.set_scene(make_results_screen())

func make_results_screen() -> Node:
	var results_scene := SOLO_RESULTS_PACKED.instantiate()
	results_scene.set_games([game])
	return results_scene
