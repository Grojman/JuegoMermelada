class_name SpawnAlMorir extends Node

## Al morir el enemigo, crea otros enemigos en su posición 

@export var enemigos: SelectionEnemies

@export var radio: float = 40.0

@export var vida: VidaEnemigo

@export var myself: Node2D


func _ready() -> void:
	if myself == null:
		myself = get_parent() as Node2D
	if vida == null:
		vida = Components.find_node_by_type(get_parent(), VidaEnemigo) as VidaEnemigo
	if vida == null:
		push_warning("SpawnAlMorir: no se ha encontrado ninguna VidaEnemigo")
		return
	vida.murio.connect(_on_murio)


func _on_murio() -> void:
	if enemigos == null or not is_instance_valid(myself):
		return 

	var centro := myself.global_position
	var spawner := Components.find_node_by_type(get_tree().root, EnemySpawner) as EnemySpawner

	for escena in enemigos.obtener_enemigos():
		var pos := centro + Vector2.RIGHT.rotated(randf() * TAU) * randf() * radio
		if spawner:
			
			spawner.crear_enemigo.call_deferred(escena, pos)
		else:
			_crear_sin_spawner.call_deferred(escena, pos)


func _crear_sin_spawner(escena: PackedScene, pos: Vector2) -> void:
	if escena == null:
		return
	var enemigo := escena.instantiate()
	get_tree().current_scene.add_child(enemigo)
	if enemigo is Node2D:
		(enemigo as Node2D).global_position = pos
