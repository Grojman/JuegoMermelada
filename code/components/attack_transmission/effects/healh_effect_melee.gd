extends Effect
class_name HealEffectMelee

func Apply(sender: Node, carry: Node, reciever: Node):
	var vida = Components.find_node_by_type(sender, VidaJugador) as VidaJugador
	vida.curar( (vida.vidaMaxima - vida.vidaActual) / 3 )
