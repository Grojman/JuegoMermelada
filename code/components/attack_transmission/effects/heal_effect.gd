extends Effect
class_name HealEffect

@export var heal_amount: float = 10

func Apply(sender: Node, carry: Node, reciever: Node):
	var vida = Components.find_node_by_type(sender, VidaJugador) as VidaJugador
	vida.curar(heal_amount)
