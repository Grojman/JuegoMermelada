extends Modifier
class_name AddDamageToMeleeWeapon

@export var amount: float = 10

func modify(player: Node, spawner: EnemySpawner) -> void:
	var mele = Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon
	(mele.self_giver.find_effect(DamageEnemy) as DamageEnemy).damage += 10
