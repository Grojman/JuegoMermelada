extends Node
@export var player: Node


func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		GameData.save_player(player)
		get_tree().change_scene_to_file("res://scenes/area_tienda.tscn")
