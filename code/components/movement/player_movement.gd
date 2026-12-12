extends MovementController
class_name PlayerMovement

@export var animation: AnimatedSprite2D

@export_group("Animaciones")
@export var prefijo_andar: String = "walk_"
@export var prefijo_quieto: String = "idle_"
@export var dir_derecha: String = "right"
@export var dir_izquierda: String = "left"
@export var dir_abajo: String = "down"
@export var dir_arriba: String = "up"

@export_group("Pasos")
@export var sonido_paso: AudioStream = preload("res://assets/sonidos/paso.wav")
@export var volumen_paso_db: float = -14.0
@export var intervalo_paso: float = 0.32
@export var variacion_tono_paso: float = 0.1

var mirando: String
var _direccion_actual: Vector2 = Vector2.ZERO
var _tiempo_paso: float = 0.0
var _reproductor_paso: AudioStreamPlayer


func _ready() -> void:
	super()
	mirando = dir_abajo
	if animation == null:
		animation = Components.find_node_by_type(myself, AnimatedSprite2D) as AnimatedSprite2D
	if sonido_paso:
		_reproductor_paso = AudioStreamPlayer.new()
		_reproductor_paso.stream = sonido_paso
		_reproductor_paso.volume_db = volumen_paso_db
		_reproductor_paso.max_polyphony = 2
		add_child(_reproductor_paso)


func _physics_process(delta: float) -> void:
	super(delta)
	_actualizar_pasos(delta)


func _actualizar_pasos(delta: float) -> void:
	if _reproductor_paso == null:
		return
	if _direccion_actual == Vector2.ZERO:
		_tiempo_paso = intervalo_paso * 0.5
		return
	_tiempo_paso += delta
	if _tiempo_paso >= intervalo_paso:
		_tiempo_paso = 0.0
		_reproductor_paso.pitch_scale = 1.0 + randf_range(-variacion_tono_paso, variacion_tono_paso)
		_reproductor_paso.play()


func calculate_direction() -> Vector2:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	_direccion_actual = direction
	_actualizar_animacion(direction)
	return direction


func _actualizar_animacion(direction: Vector2) -> void:
	if animation == null:
		return

	if direction == Vector2.ZERO:
		var idle := prefijo_quieto + mirando
		if animation.sprite_frames.has_animation(idle):
			animation.play(idle)
		else:
			animation.stop()
			animation.frame = 0
		return

	if absf(direction.x) > absf(direction.y):
		mirando = dir_derecha if direction.x > 0 else dir_izquierda
	else:
		mirando = dir_abajo if direction.y > 0 else dir_arriba

	var andar := prefijo_andar + mirando
	if animation.sprite_frames.has_animation(andar):
		animation.play(andar)
