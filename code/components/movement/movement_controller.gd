extends Node
class_name MovementController

@export var speed: float = 400
## Nodo que se mueve. Si se deja vacío, se usa el padre.
@export var myself: Node2D


func _ready() -> void:
	if myself == null:
		myself = get_parent() as Node2D


func calculate_direction() -> Vector2:
	return Vector2.ZERO


func calculate_velocity() -> Vector2:
	return calculate_direction() * speed


func _physics_process(delta: float) -> void:
	if not is_instance_valid(myself):
		return
	var m: CharacterBody2D = myself as CharacterBody2D
	if m != null:
		m.velocity = calculate_velocity()
		m.move_and_slide()
		return
	myself.position += calculate_velocity() * delta
