class_name PatronCirculo extends PatronSpawn

# Todos los enemigos aparecen a la vez en círculo alrededor del jugador.

# Radio del círculo. Si es 0, se usa justo fuera de la pantalla.
@export var radio: float = 0.0


func ejecutar(enemigos: Array[PackedScene], spawner: EnemySpawner) -> void:
	if enemigos.is_empty():
		return
	var centro := obtener_centro(spawner)
	var r := radio if radio > 0.0 else distancia_fuera_pantalla(spawner)
	var paso := TAU / enemigos.size()
	var desfase := randf() * TAU # Para que el círculo no empiece siempre en el mismo ángulo

	for i in enemigos.size():
		var angulo := desfase + paso * i
		spawner.crear_enemigo(enemigos[i], centro + Vector2.RIGHT.rotated(angulo) * r)
