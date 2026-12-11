extends Area2D
class_name ParryEnemies

var enemies_in_site: Array[Node2D] = []

func _ready() -> void:
	body_entered.connect(_store_enemie)
	body_exited.connect(_remove_enemi)

func get_enemy() -> Node2D:
	return enemies_in_site.pick_random()
func _store_enemie(enemie: Node):
	enemies_in_site.append(enemie)
func _remove_enemi(enemi: Node):
	enemies_in_site.remove_at(enemies_in_site.find(enemi))
