extends MovementController

class_name EnemyMovement

@export var player: Node2D


func calculate_direction() -> Vector2:
	return myself.position.direction_to(player.position)
