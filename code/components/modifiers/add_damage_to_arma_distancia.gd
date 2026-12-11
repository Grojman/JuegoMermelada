extends Modifier
class_name IncreaseDistanciaArma
var amount: float = 25

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	titulo = "Metallic bloodlust"
	descripcion = "+25 damage on the ranged weapon"
	coste_vida = 30
	ruta_imagen = "res://assets/mejoras/madaño.png"



func modify(player: Node, spawner: EnemySpawner) -> void:
	((Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia).efectos.find_effect(DamageEnemy) as DamageEnemy).damage += amount

func change_value(new_value: float) -> void:
	amount = new_value
