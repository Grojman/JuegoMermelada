extends Modifier
class_name AddDashCooldown
var amount: float = 0.1

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	titulo = "Sonical resonance"
	descripcion = "- 0.1 on the dash's cooldown"
	coste_vida = 10
	ruta_imagen = "res://assets/mejoras/velocidad.png"

func modify(player: Node, spawner: EnemySpawner) -> void:
	(Components.find_node_by_type(player, DashComponent) as DashComponent).cooldown -= amount

func change_value(new_value: float) -> void:
	amount = new_value
