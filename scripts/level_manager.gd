extends Node

var last_game = -1
var p1_win = 0
var p2_win = 0

var game = 0

func select_level():
	if game == 1:
		game = 0
		get_tree().change_scene_to_file("res://scenes/tag_grassland.tscn")
	else:
		game = 1
		get_tree().change_scene_to_file("res://scenes/tag_stone.tscn")
