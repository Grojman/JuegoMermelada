extends Node
class_name MovementController

@export var speed: float = 400
## Nodo que se mueve. Si se deja vacío, se usa el padre.
@export var myself: Node2D
var knockback: Vector2 = Vector2.ZERO
@export var knockback_friction: float = 2000
@export var knockback_resistance: float = 1.0
func apply_knockback(impulse: Vector2) -> void:
	knockback += impulse * knockback_resistance
func calculate_direction() -> Vector2:
	return Vector2.ZERO

func _ready() -> void:
	if myself == null:
		myself = get_parent() as Node2D

func calculate_velocity() -> Vector2:
	return calculate_direction() * speed


func _physics_process(delta: float) -> void:
	var vel := calculate_velocity() + knockback
	knockback = knockback.move_toward(Vector2.ZERO, knockback_friction * delta)
	var m: CharacterBody2D = myself as CharacterBody2D
	if m != null:
		m.velocity = calculate_velocity()
		m.velocity = vel
		m.move_and_slide()
		return
	myself.position += calculate_velocity() * delta
	myself.position += vel * delta
