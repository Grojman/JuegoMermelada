extends Area2D
class_name ParryEnemies

const ENEMIGO_LAYER := 2

var enemies_in_site: Array[Node2D] = []

func _ready() -> void:
	collision_layer = 0
	collision_mask = ENEMIGO_LAYER
	body_entered.connect(_store_enemie)
	body_exited.connect(_remove_enemi)

func get_enemy() -> Node2D:
	enemies_in_site = enemies_in_site.filter(func(e): return is_instance_valid(e))
	if enemies_in_site.is_empty():
		return null
	return enemies_in_site.pick_random()

func _store_enemie(enemie: Node):
	if enemie == owner or enemie.is_in_group("jugador"):
		return
	if enemie is Node2D and not enemies_in_site.has(enemie):
		enemies_in_site.append(enemie)

func _remove_enemi(enemi: Node):
	enemies_in_site.erase(enemi)
