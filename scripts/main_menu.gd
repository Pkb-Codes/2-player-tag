extends Node

@onready var camera = $Camera2D
@onready var buttons = $CanvasLayer/Control/buttons
@onready var ins_pos = $"instructions_page".global_position + Vector2(0, 250)
@onready var canvas = $CanvasLayer
@onready var title = $CanvasLayer/tag
var target_y = -300
var start_sequence = false
var title_move_speed = 4

func _on_start_button_pressed() -> void:
	start_sequence = true
	buttons.visible = false
	ins_pos.x = camera.global_position.x

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _process(_delta: float) -> void:
	if start_sequence: 
		if camera.global_position.y > ins_pos.y:
			camera.global_position.y -= title_move_speed
			title.global_position.y -= title_move_speed * 0.3
		else:
			canvas.visible = false
			camera.global_position = ins_pos
			await get_tree().create_timer(0.3).timeout
			$instructions_page/tag_play_button.visible = true
			$instructions_page/Label.visible = true
	
func _on_tag_play_button_pressed() -> void:
	LevelManager.select_level()
	#if LevelManager.select_level() == 0:
		#get_tree().change_scene_to_file("res://scenes/tag_grassland.tscn")
	#elif LevelManager.select_level() == 1:
		#get_tree().change_scene_to_file("res://scenes/tag_stone.tscn")
