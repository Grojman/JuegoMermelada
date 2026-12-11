extends Modifier
class_name IncreaseSpeed

var amount: float = 20

func _init() -> void:
	titulo = "Engine's acceleration"
	descripcion = "+20 speed"
	coste_vida = 10
	ruta_imagen = "res://assets/mejoras/propulsor.png"


func modify(player: Node, spawner: EnemySpawner) -> void:
	var a = Components.find_node_by_type(player, MovementController) as MovementController
	a.speed += amount

func change_value(new_value: float) -> void:
	amount = new_value
