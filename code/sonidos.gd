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
const FONDO := preload("res://assets/sonidos/fondo.mp3")
const MUSICA_MENU := preload("res://assets/sonidos/musicaMenu.ogg")
const HOVER := preload("res://assets/sonidos/hoverButton.ogg")

var _musica: AudioStreamPlayer
var _tween_musica: Tween


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().node_added.connect(_on_node_added)


func _on_node_added(nodo: Node) -> void:
	if nodo is BaseButton:
		(nodo as BaseButton).pressed.connect(reproducir.bind(CLICK))
		(nodo as BaseButton).mouse_entered.connect(reproducir.bind(HOVER))


func reproducir(stream: AudioStream, volumen_db: float = 0.0) -> void:
	if stream == null:
		return
	var reproductor := AudioStreamPlayer.new()
	reproductor.stream = stream
	reproductor.volume_db = volumen_db
	add_child(reproductor)
	reproductor.finished.connect(reproductor.queue_free)
	reproductor.play()


func poner_musica(stream: AudioStream, volumen_db: float = 0.0, fundido: float = 1.5) -> void:
	if stream == null:
		return
	if _musica == null:
		_musica = AudioStreamPlayer.new()
		add_child(_musica)
	if _tween_musica and _tween_musica.is_valid():
		_tween_musica.kill()
	if _musica.stream != stream or not _musica.playing:
		if stream is AudioStreamMP3:
			(stream as AudioStreamMP3).loop = true
		elif stream is AudioStreamOggVorbis:
			(stream as AudioStreamOggVorbis).loop = true
		_musica.stream = stream
		_musica.volume_db = -60.0
		_musica.play()
	_tween_musica = create_tween()
	_tween_musica.tween_property(_musica, "volume_db", volumen_db, fundido)


func parar_musica(fundido: float = 1.5) -> void:
	if _musica == null or not _musica.playing:
		return
	if _tween_musica and _tween_musica.is_valid():
		_tween_musica.kill()
	_tween_musica = create_tween()
	_tween_musica.tween_property(_musica, "volume_db", -60.0, fundido)
	_tween_musica.tween_callback(_musica.stop)
