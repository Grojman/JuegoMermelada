extends Control

@export var button_start: Button
@export var button_exit: Button


func _ready() -> void:
	button_start.pressed.connect(_on_button_start_pressed)
	button_exit.pressed.connect(_on_button_exit_pressed)


func _on_button_start_pressed() -> void:
	GameData.reiniciar()
	get_tree().change_scene_to_file("res://scenes/intro.tscn")


func _on_button_exit_pressed() -> void:
	get_tree().quit()
