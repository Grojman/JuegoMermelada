class_name WaveGroup extends Resource

#Este clase dice que enemigos salen, como y cuando aparecen

@export var enemies: SelectionEnemies
@export var patron: PatronSpawn
## Segundos desde el inicio de la oleada hasta que empieza este grupo.
@export var retraso_inicio: float = 0.0


func ejecutar(spawner: EnemySpawner) -> void:
	if enemies == null or patron == null:
		push_warning("WaveGroup: falta asignar 'enemies' o 'patron'")
		return
	if retraso_inicio > 0.0:
		await spawner.get_tree().create_timer(retraso_inicio).timeout
		if not is_instance_valid(spawner):
			return
	await patron.ejecutar(enemies.obtener_enemigos(), spawner)
