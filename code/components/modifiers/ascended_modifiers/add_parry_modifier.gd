extends Modifier
class_name AddParryModifier

func _init() -> void:
	titulo = "A Fuking parry"
	descripcion = "Melee attack on negative health parries the bullets"
	coste_vida = 30
	ruta_imagen = "res://assets/mejoras/parry.png"

func modify(player: Node, spawner: EnemySpawner) -> void:
	(Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon).self_giver.add_effect(ParryBullet.new())
