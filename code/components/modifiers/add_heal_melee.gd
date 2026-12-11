extends Modifier
class_name AddHealMelee

var amount: float = 10

func _init() -> void:
	titulo = "Ominous pact"
	descripcion = "+10 flat healing on the melee weapon"
	coste_vida = 20
	ruta_imagen = "res://assets/mejoras/marapido.png"


func modify(player: Node, spawner: EnemySpawner) -> void:
	var mele = Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon
	(mele.self_giver.find_effect(HealEffectMelee) as HealEffectMelee).extra += amount

func change_value(new_value: float) -> void:
	amount = new_value
