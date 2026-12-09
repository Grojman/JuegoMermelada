extends Modifier
class_name IncreaseSpeed

var amount: float = 20

func _init() -> void:
	titulo = "Turbo cocaina"
	descripcion = "Vas mas rapido"
	coste_vida = 10

func modify(player: Node, spawner: EnemySpawner) -> void:
	var a = Components.find_node_by_type(player, MovementController) as MovementController
	a.speed += amount
