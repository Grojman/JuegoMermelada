class_name PatronGoteo extends PatronSpawn

## Los enemigos salen de uno en uno, cada uno en un punto aleatorio fuera de la pantalla.

## Segundos entre un enemigo y el siguiente.
@export var intervalo: float = 1.0


func ejecutar(enemigos: Array[PackedScene], spawner: EnemySpawner) -> void:
	for i in enemigos.size():
		spawner.crear_enemigo(enemigos[i], posicion_aleatoria_fuera(spawner))
		# No esperar después del último
		if i < enemigos.size() - 1:
			if not await esperar(spawner, intervalo):
				return
