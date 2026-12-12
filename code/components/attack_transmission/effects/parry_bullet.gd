extends Effect
class_name ParryBullet

var efectos_devueltos: EffectsGiver

func Apply(sender: Node, carry: Node, reciever: Node):
	var enemies = Components.find_node_by_type(sender, ParryEnemies) as ParryEnemies
	if reciever is Bala:
		print('a')
		efectos_devueltos = Components.find_node_by_type(sender, ArmaDistancia).efectos
		var c = EffectsContainer.new()
		efectos_devueltos.prepare_container(c)
		reciever.contenedor = c
		reciever.direccion = reciever.global_position.direction_to(-reciever.direccion if enemies.enemies_in_site.size() == 0 else enemies.get_enemy().global_position)
		reciever.velocidad += 20
