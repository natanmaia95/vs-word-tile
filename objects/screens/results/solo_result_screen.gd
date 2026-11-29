extends Control

var games : Array = []

func set_games(list:Array):
	games = list

func _ready() -> void:
	var game = games.get(0)
	if not game: return
	
	$LabelTest.text = "SCORE: %04d" % [game.score]
	
	pass
