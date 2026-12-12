extends Modifier
class_name AddAtravesarModifier

func _init() -> void:
	titulo = "Harder than..."
	descripcion = "Ranged bullets pierce through enemies"
	coste_vida = 30
	ruta_imagen = "res://assets/mejoras/atravesar.png"
	appear_once = true

func modify(player: Node, spawner: EnemySpawner) -> void:
	if not ya_aplicado(player):
		_efectos(player).add_effect(AtravesarBala.new())

func ya_aplicado(player: Node) -> bool:
	return _efectos(player).find_effect(AtravesarBala) != null

func _efectos(player: Node) -> EffectsGiver:
	return (Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia).efectos
