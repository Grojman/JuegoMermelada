extends CharacterBody2D

@export var mele: Node2D

func _physics_process(delta: float) -> void:
	mele.rotation = (
		get_global_mouse_position() - global_position
	).angle()
