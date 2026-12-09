extends Effect
class_name Knockback

var force: float = 600

func Apply(sender: Node, carry: Node, reciever: Node):
		var mov = Components.find_node_by_type(reciever, MovementController) as MovementController
		if mov == null or not (reciever is Node2D):
				return
		var dir := _direction(sender, carry, reciever as Node2D)
		mov.apply_knockback(dir * force)

func _direction(sender: Node, carry: Node, reciever: Node2D) -> Vector2:
		if carry is Bala:
				return (carry as Bala).direccion.normalized()
		if carry is Node2D:
				return (carry as Node2D).global_position.direction_to(reciever.global_position)
		if sender is Node2D:
				return (sender as Node2D).global_position.direction_to(reciever.global_position)
		return Vector2.ZERO
