class_name PatronGoteo extends PatronSpawn


@export var intervalo: float = 1.0


func ejecutar(enemigos: Array[PackedScene], spawner: EnemySpawner) -> void:
	for i in enemigos.size():
		spawner.crear_enemigo(enemigos[i], posicion_aleatoria_fuera(spawner))
		if i < enemigos.size() - 1:
			if not await esperar(spawner, intervalo):
				return
