extends Node
class_name EnemySpawner

signal oleada_empezada(numero: int)
signal oleada_terminada(numero: int)
signal todas_terminadas

@export var oleadas: Array[Wave] = []
@export var tiempo_entre_oleadas: float = 3.0

@export var empezar_automaticamente: bool = true

@export var avanzar_automaticamente: bool = true

@export var multiplicador_vida: float = 1.0

var oleada_actual: int = -1 # Índice en el array -1 = aún no ha empezado ninguna
var vivos: int = 0
var grupos_pendientes: int = 0
var en_oleada: bool = false


func _ready() -> void:
	if empezar_automaticamente:
		siguiente_oleada.call_deferred()


func numero_oleada() -> int:
	return oleada_actual + 1


func siguiente_oleada() -> void:
	if en_oleada:
		return
	oleada_actual += 1
	if oleada_actual >= oleadas.size():
		todas_terminadas.emit()
		return

	var oleada := oleadas[oleada_actual]
	en_oleada = true
	vivos = 0
	grupos_pendientes = 0
	oleada_empezada.emit(numero_oleada())

	if oleada != null:
		grupos_pendientes = oleada.groups.size()
		for grupo in oleada.groups:
			_ejecutar_grupo(grupo)

	_comprobar_fin() 


func crear_enemigo(escena: PackedScene, posicion: Vector2) -> Node:
	if escena == null:
		return null
	var enemigo := escena.instantiate()

	var vida := Components.find_node_by_type(enemigo, VidaEnemigo) as VidaEnemigo
	if vida != null and multiplicador_vida != 1.0:
		vida.vidaMaxima = maxi(1, roundi(vida.vidaMaxima * multiplicador_vida))

	vivos += 1
	enemigo.tree_exited.connect(_on_enemigo_eliminado, CONNECT_ONE_SHOT)

	get_tree().current_scene.add_child(enemigo)
	if enemigo is Node2D:
		(enemigo as Node2D).global_position = posicion
	return enemigo


func _ejecutar_grupo(grupo: WaveGroup) -> void:
	if grupo != null:
		await grupo.ejecutar(self)
	if not is_instance_valid(self) or not is_inside_tree():
		return
	grupos_pendientes -= 1
	_comprobar_fin()


func _on_enemigo_eliminado() -> void:
	if not is_inside_tree():
		return
	vivos -= 1
	_comprobar_fin()


func _comprobar_fin() -> void:
	if not en_oleada or grupos_pendientes > 0 or vivos > 0:
		return
	en_oleada = false
	oleada_terminada.emit(numero_oleada())

	if avanzar_automaticamente:
		await get_tree().create_timer(tiempo_entre_oleadas).timeout
		if is_inside_tree():
			siguiente_oleada()
