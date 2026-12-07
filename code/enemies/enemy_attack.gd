extends CharacterBody2D
@export var area2d: Area2D

func _ready() -> void:
	area2d.body_entered.connect(_on_body_entered)
func _on_body_entered(body: Node2D) -> void:
	var mov = Components.find_node_by_type(body, VidaJugador) as VidaJugador
	if mov != null:
		mov.recibirDaño(500)
