extends Effect
class_name AtravesarBala

func Apply(sender: Node, carry: Node, reciever: Node):
	if carry is Bala and Components.find_node_by_type(reciever, VidaEnemigo) != null:
		(carry as Bala).atravesar()
