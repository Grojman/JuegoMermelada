class_name MovimientoEnemigo extends MovementController


@export var player: Node2D

@export_group("Separación")
@export var radio_separacion: float = 180.0

@export var fuerza_separacion: float = 2.5

@export_group("Sprite")

@export var sprite: Node2D
@export var sprite_mira_izquierda: bool = false

@export_group("Sonido")
@export var sonido_movimiento: AudioStream
@export var volumen_movimiento_db: float = 0.0

const GRUPO_ENEMIGOS := "enemigos"

var _reproductor_movimiento: AudioStreamPlayer2D


func _ready() -> void:
	super()
	if player == null:
		player = get_tree().get_first_node_in_group("jugador") as Node2D
	if myself:
		myself.add_to_group(GRUPO_ENEMIGOS)
	if sprite == null and myself:
		sprite = Components.find_node_by_type(myself, AnimatedSprite2D) as Node2D
	if sonido_movimiento:
		_reproductor_movimiento = AudioStreamPlayer2D.new()
		_reproductor_movimiento.stream = sonido_movimiento
		_reproductor_movimiento.volume_db = volumen_movimiento_db
		_reproductor_movimiento.finished.connect(_actualizar_sonido_movimiento)
		myself.add_child.call_deferred(_reproductor_movimiento)


func _process(_delta: float) -> void:
	_actualizar_sonido_movimiento()


func _actualizar_sonido_movimiento() -> void:
	if _reproductor_movimiento == null or not _reproductor_movimiento.is_inside_tree():
		return
	var cuerpo := myself as CharacterBody2D
	var moviendose := is_physics_processing() and cuerpo != null and cuerpo.velocity.length() > 1.0
	if moviendose and not _reproductor_movimiento.playing:
		_reproductor_movimiento.play()
	elif not moviendose and _reproductor_movimiento.playing:
		_reproductor_movimiento.stop()


func _physics_process(delta: float) -> void:
	super(delta)
	_girar_sprite()


func _girar_sprite() -> void:
	var cuerpo := myself as CharacterBody2D
	if not is_instance_valid(sprite) or cuerpo == null:
		return
	var va_izquierda: bool
	if cuerpo.velocity.x < -1.0:
		va_izquierda = true
	elif cuerpo.velocity.x > 1.0:
		va_izquierda = false
	else:
		return 
	var girar := va_izquierda != sprite_mira_izquierda
	sprite.scale.x = -absf(sprite.scale.x) if girar else absf(sprite.scale.x)


func separacion() -> Vector2:
	if radio_separacion <= 0.0 or not is_instance_valid(myself):
		return Vector2.ZERO
	var empuje := Vector2.ZERO
	for otro in get_tree().get_nodes_in_group(GRUPO_ENEMIGOS):
		if otro == myself or not otro is Node2D:
			continue
		var diferencia: Vector2 = myself.global_position - (otro as Node2D).global_position
		var distancia := diferencia.length()
		if distancia > 0.0 and distancia < radio_separacion:

			empuje += diferencia / distancia * (1.0 - distancia / radio_separacion)
	return empuje * fuerza_separacion


func hay_jugador() -> bool:
	return is_instance_valid(player) and is_instance_valid(myself)


func direccion_al_jugador() -> Vector2:
	if not hay_jugador():
		return Vector2.ZERO
	return myself.global_position.direction_to(player.global_position)

func distancia_al_jugador() -> float:
	if not hay_jugador():
		return INF
	return myself.global_position.distance_to(player.global_position)
