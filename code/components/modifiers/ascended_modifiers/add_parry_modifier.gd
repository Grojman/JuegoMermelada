extends Modifier
class_name AddParryModifier

func _init() -> void:
	titulo = "A Fuking parry"
	descripcion = "Melee attack on negative health parries the bullets"
	coste_vida = 30
	ruta_imagen = "res://assets/mejoras/parry.png"
	appear_once = true

func modify(player: Node, spawner: EnemySpawner) -> void:
	if not ya_aplicado(player):
		_efectos(player).add_effect(ParryBullet.new())

func ya_aplicado(player: Node) -> bool:
	return _efectos(player).find_effect(ParryBullet) != null

func _efectos(player: Node) -> EffectsGiver:
	return (Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon).self_giver
