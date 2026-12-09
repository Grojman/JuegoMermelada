extends Effect
class_name DamageEnemyBasedHealth
@export var damage: float = 10

func Apply(sender: Node, carry: Node, reciever: Node):
	var vida_jugador = Components.find_node_by_type(sender, Vida) as Vida
	var vida = Components.find_node_by_type(reciever, VidaEnemigo) as VidaEnemigo
	if vida != null:
		vida.recibirDaño(damage + ((vida_jugador.vidaMaxima - vida_jugador.vidaActual) / 3) )
