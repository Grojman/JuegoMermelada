extends Effect
class_name ReboteBala

@export var max_rebotes: int = 3

func Apply(sender: Node, carry: Node, reciever: Node):
	if carry is Bala and reciever is TileMapLayer:
		(carry as Bala).rebotar(max_rebotes)
