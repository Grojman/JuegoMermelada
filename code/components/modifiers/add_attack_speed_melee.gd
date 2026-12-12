extends Modifier
class_name AddAttackSpeedMelee
var amount: float = 25

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	titulo = "Blood frenzy"
	descripcion = "+ 15 attack speed on the melee weapon"
	coste_vida = 15
	ruta_imagen = "res://assets/mejoras/marapido.png"



func modify(player: Node, spawner: EnemySpawner) -> void:
	(Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon).cooldown -= amount
	(Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon).add_animation_duration(-amount / 3)

func change_value(new_value: float) -> void:
	amount = new_value
