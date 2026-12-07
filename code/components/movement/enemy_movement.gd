extends MovementController

class_name EnemyMovement

@export var player: Node2D

func _ready() -> void:
	if player == null:
		player = get_tree().get_first_node_in_group("jugador")
		
func calculate_direction() -> Vector2:
	return myself.position.direction_to(player.position)
