extends Modifier
class_name AddAttackSpeedArmaDistancia
var amount: float = 25

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	titulo = "Ammunition overload"
	descripcion = "+ 15 attack speed on the ranged weapon"
	coste_vida = 15
	ruta_imagen = "res://assets/mejoras/marapido.png"

func modify(player: Node, spawner: EnemySpawner) -> void:
	(Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia).cooldown -= amount

func change_value(new_value: float) -> void:
	amount = new_value
