extends Effect
class_name HealEffectMelee

var extra: float = 0

func Apply(sender: Node, carry: Node, reciever: Node):
	var vida = Components.find_node_by_type(sender, VidaJugador) as VidaJugador
	vida.curar( (vida.vidaMaxima - vida.vidaActual) / (3 - (2 if vida.vidaActual < 0 else 0))  + extra)
