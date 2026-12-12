extends Effect
class_name ParryBullet

var efectos_devueltos: EffectsGiver

func Apply(sender: Node, carry: Node, reciever: Node):
	if not reciever is Bala:
			return
	var bala := reciever as Bala

	var arma := Components.find_node_by_type(sender, ArmaDistancia) as ArmaDistancia
	var c := EffectsContainer.new()
	arma.efectos.prepare_container(c)
	bala.contenedor = c

	bala.lanzador = sender
	bala.set_deferred("collision_mask", 2 | 4)

	var enemies := Components.find_node_by_type(sender, ParryEnemies) as ParryEnemies
	var target: Node2D = enemies.get_enemy() if enemies else null
	if target:
			bala.direccion = bala.global_position.direction_to(target.global_position)
	else:
			bala.direccion = -bala.direccion
	bala.rotation = bala.direccion.angle()
	bala.velocidad += 200
