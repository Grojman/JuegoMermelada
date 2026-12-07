extends Effect
class_name DamageEnemy
@export var damage: float = 10

func Apply(sender: Node, carry: Node, reciever: Node):
	var vida = Components.find_node_by_type(reciever, VidaEnemigo) as VidaEnemigo
	if vida != null:
		vida.recibirDaño(damage)
