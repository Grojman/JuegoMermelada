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
	var efectos := (Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia).efectos
	# The ranged weapon uses DamageEnemyBasedHealth, not DamageEnemy
	var dano = efectos.find_effect(DamageEnemyBasedHealth)
	if dano == null:
		dano = efectos.find_effect(DamageEnemy)
	if dano == null:
		push_warning("IncreaseDistanciaArma: the ranged weapon has no damage effect")
		return
	dano.damage += amount

func change_value(new_value: float) -> void:
	amount = new_value
