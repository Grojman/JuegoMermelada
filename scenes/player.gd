extends CharacterBody2D

@export var mele: Node2D
@export var distancia: Node2D

func _physics_process(delta: float) -> void:
	var angle := (get_global_mouse_position() - global_position).angle()
	mele.rotation = angle
	distancia.rotation = angle
	
