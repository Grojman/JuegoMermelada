class_name DeathController
extends Node

@export var component : VidaJugador
@export var death_panel : Panel


func _ready() -> void:
	death_panel.modulate.a = 0.0
	death_panel.visible = false
	component.murio.connect(_show_death_panel)
	
func _show_death_panel() -> void:
	var tween = create_tween()
	death_panel.visible = true
	tween.tween_property(
		death_panel,
		"modulate:a",
		1.0,
		0.5
	)
