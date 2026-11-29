extends Node

const MAIN_MENU = preload("uid://d0ly2ci6s0ka4")

func _ready() -> void:
	Main.set_scene(MAIN_MENU.instantiate())
