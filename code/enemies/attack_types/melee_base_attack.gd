class_name AtaqueContacto extends Node
@export var hurtbox: Area2D

@export var daño: int = 500

func _ready() -> void:
	if hurtbox == null:
		hurtbox = Components.find_node_by_type(get_parent(), Area2D) as Area2D

	hurtbox.body_entered.connect(_on_body_entered)
func _on_body_entered(body: Node2D) -> void:
	var mov = Components.find_node_by_type(body, VidaJugador) as VidaJugador
	if mov != null:
		mov.recibirDaño(daño)
  
