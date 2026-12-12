extends Node
class_name EnemySpawner


signal oleada_empezada(numero: int)
signal oleada_terminada(numero: int)

@export var oleadas: Array[Wave] = []
@export var generador: GeneradorOleadas

@export var empezar_automaticamente: bool = true

@export var avanzar_automaticamente: bool = false
@export var tiempo_entre_oleadas: float = 3.0

@export var multiplicador_vida: float = 1.0

@export var escalado_oleadas_extra: float = 0.2

var oleada_actual: int = -1 # Índice de la oleada en curso; -1 = aún no ha empezado ninguna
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
	oleada_actual = GameData.oleada_actual

	var oleada := _obtener_oleada(oleada_actual)
	if oleada == null:
		push_warning("EnemySpawner: no hay ninguna oleada configurada")
		return

	en_oleada = true
	vivos = 0
	grupos_pendientes = oleada.groups.size()
	oleada_empezada.emit(numero_oleada())

	for grupo in oleada.groups:
		_ejecutar_grupo(grupo)

	_comprobar_fin()


func _obtener_oleada(indice: int) -> Wave:
	if indice < oleadas.size() and oleadas[indice] != null:
		return oleadas[indice]
	if generador:
		return generador.generar(maxi(0, indice - oleadas.size()))
	for i in range(mini(indice, oleadas.size() - 1), -1, -1):
		if oleadas[i] != null:
			return oleadas[i]
	return null



func _oleadas_extra() -> int:
	return maxi(0, oleada_actual - (oleadas.size() - 1))



func crear_enemigo(escena: PackedScene, posicion: Vector2) -> Node:
	if escena == null:
		return null
	var enemigo := escena.instantiate()


	var multiplicador := multiplicador_vida * (1.0 + escalado_oleadas_extra * _oleadas_extra())
	var vida := Components.find_node_by_type(enemigo, VidaEnemigo) as VidaEnemigo
	if vida != null and multiplicador != 1.0:
		vida.vidaMaxima = maxi(1, roundi(vida.vidaMaxima * multiplicador))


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
	# Al cambiar de escena se eliminan todos los enemigos: no hacer nada
	if not is_inside_tree():
		return
	vivos -= 1
	_comprobar_fin()


func _comprobar_fin() -> void:
	if not en_oleada or grupos_pendientes > 0 or vivos > 0:
		return
	en_oleada = false
	# Se guarda antes de avisar, por si quien escucha cambia de escena (la tienda)
	GameData.oleada_actual = oleada_actual + 1
	oleada_terminada.emit(numero_oleada())

	if avanzar_automaticamente:
		await get_tree().create_timer(tiempo_entre_oleadas).timeout
		if is_inside_tree():
			siguiente_oleada()
