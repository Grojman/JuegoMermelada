class_name PatronSpawn extends Resource

@export var margen_fuera_pantalla: float = 100.0


func ejecutar(_enemigos: Array[PackedScene], _spawner: EnemySpawner) -> void:
	pass


func obtener_jugador(spawner: EnemySpawner) -> Node2D:
	return spawner.get_tree().get_first_node_in_group("jugador") as Node2D


func obtener_centro(spawner: EnemySpawner) -> Vector2:
	var jugador := obtener_jugador(spawner)
	if jugador:
		return jugador.global_position
	var spawner_2d := spawner as Node
	if spawner_2d is Node2D:
		return (spawner_2d as Node2D).global_position
	return Vector2.ZERO

func distancia_fuera_pantalla(spawner: EnemySpawner) -> float:
	var tamano := spawner.get_viewport().get_visible_rect().size
	return tamano.length() / 2.0 + margen_fuera_pantalla


func posicion_aleatoria_fuera(spawner: EnemySpawner) -> Vector2:
	var angulo := randf() * TAU
	return obtener_centro(spawner) + Vector2.RIGHT.rotated(angulo) * distancia_fuera_pantalla(spawner)

func esperar(spawner: EnemySpawner, segundos: float) -> bool:
	if segundos > 0.0:
		await spawner.get_tree().create_timer(segundos).timeout
	return is_instance_valid(spawner)
