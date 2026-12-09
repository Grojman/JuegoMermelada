extends Effect
class_name DamagePlayer
@export var damage: float = 10

func Apply(sender: Node, carry: Node, reciever: Node):
	var vida = Components.find_node_by_type(reciever, VidaJugador) as VidaJugador
	if vida != null:
		vida.recibirDaño(damage)
