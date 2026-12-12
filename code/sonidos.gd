extends Node

const ABRIR_TIENDA := preload("res://assets/sonidos/abrirTienda.ogg")
const CERRAR_TIENDA := preload("res://assets/sonidos/cerrarTienda.ogg")
const CERCA_TIENDA := preload("res://assets/sonidos/cercaTienda.ogg")
const OBTENER_MEJORA := preload("res://assets/sonidos/obtenerMejora.ogg")
const CLICK := preload("res://assets/sonidos/clickButton.ogg")
const DISPARO_DISTANCIA := preload("res://assets/sonidos/disparoDistancia.ogg")
const ATAQUE_MELEE := preload("res://assets/sonidos/ataqueMelee.ogg")
const MORIR := preload("res://assets/sonidos/morir.ogg")
const MORIR_ENEMIGO := preload("res://assets/sonidos/morirEnemigo.mp3")
const MOV_NIDO := preload("res://assets/sonidos/movNido.ogg")


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().node_added.connect(_on_node_added)


func _on_node_added(nodo: Node) -> void:
	if nodo is BaseButton:
		(nodo as BaseButton).pressed.connect(reproducir.bind(CLICK))


func reproducir(stream: AudioStream, volumen_db: float = 0.0) -> void:
	if stream == null:
		return
	var reproductor := AudioStreamPlayer.new()
	reproductor.stream = stream
	reproductor.volume_db = volumen_db
	add_child(reproductor)
	reproductor.finished.connect(reproductor.queue_free)
	reproductor.play()
