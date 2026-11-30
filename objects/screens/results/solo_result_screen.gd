extends Control
var GAME = load("uid://xq3x136vosno")
var MAIN_MENU = load("uid://d0ly2ci6s0ka4")

var games : Array = []

func set_games(list:Array):
	games = list

func _ready() -> void:
	var game = games.get(0)
	if not game: return
	
	%RawScore.text = "%d" % [game.score]
	%Discards.text = "%d" % [-game.discards]
	%TotalScore.text = "%d" % [game.score-game.discards]
	
	%Replay.pressed.connect(func() -> void:
		Main.set_scene(GAME.instantiate())
	)
	%Menu.pressed.connect(func() -> void:
		Main.set_scene(MAIN_MENU.instantiate())
	)
