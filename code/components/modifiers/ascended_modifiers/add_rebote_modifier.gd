extends Modifier
class_name AddReboteModifier

var amount: int = 3

func _init() -> void:
	titulo = "Ricochet doctrine"
	descripcion = "Ranged bullets bounce off buildings"
	coste_vida = 30
	ruta_imagen = "res://assets/mejoras/madaño.png"

func modify(player: Node, spawner: EnemySpawner) -> void:
	var efectos := (Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia).efectos
	var existente := efectos.find_effect(ReboteBala) as ReboteBala
	if existente:
		existente.max_rebotes += amount
	else:
		var rebote := ReboteBala.new()
		rebote.max_rebotes = amount
		efectos.add_effect(rebote)

func change_value(new_value: float) -> void:
	amount = int(new_value)
