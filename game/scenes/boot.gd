extends Control

const MAIN_MENU_SCENE: PackedScene = preload("res://game/scenes/main_menu.tscn")

func _ready() -> void:
	var menu := MAIN_MENU_SCENE.instantiate()
	add_child(menu)
