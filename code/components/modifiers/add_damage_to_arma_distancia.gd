extends Modifier
class_name IncreaseDistanciaArma
var amount: float = 25

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	titulo = "Pium"
	descripcion = "Pau pau"
	coste_vida = 30


func modify(player: Node, spawner: EnemySpawner) -> void:
	((Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia).efectos.find_effect(DamageEnemy) as DamageEnemy).damage += amount
