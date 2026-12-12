extends Modifier
class_name AddDamageToMeleeWeapon

var amount: float = 10

func _init() -> void:
	titulo = "Insurrection's subyugation"
	descripcion = "+10 damage on the melee weapon"
	coste_vida = 20
	ruta_imagen = "res://assets/mejoras/marapido.png"


func modify(player: Node, spawner: EnemySpawner) -> void:
	var mele = Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon
	(mele.self_giver.find_effect(DamageEnemy) as DamageEnemy).damage += amount

func change_value(new_value: float) -> void:
	amount = new_value
