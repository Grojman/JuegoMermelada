class_name VidaEnemigo extends Vida

@export var myself: Node

@export_group("Muerte")
@export var animacion_muerte: StringName = &"death"

@export var sprite: AnimatedSprite2D

@export var ocultar_barra_vida: bool = true

@export var flash_duracion: float = 0.15
var _flash_tween: Tween

func _flash(_a, _b) -> void:
	if not is_instance_valid(sprite) or not (sprite.material is ShaderMaterial):
		return
	if _flash_tween and _flash_tween.is_valid():
		_flash_tween.kill()  # si le pegas rápido dos veces, reinicia el flash
		_flash_tween = sprite.create_tween()
		_flash_tween.tween_property(sprite.material, "shader_parameter/flash_amount", 0.0, flash_duracion).from(1.0)


func _ready() -> void:
	super()
	if myself == null:
		myself = get_parent()
	if sprite == null and myself:
		sprite = Components.find_node_by_type(myself, AnimatedSprite2D) as AnimatedSprite2D
	dañoRecibido.connect(_flash)

func recibirDaño(cantidad: int, puedeMatar: bool = true) -> void:
	if muerto or cantidad <= 0:
		return

	dañoRecibido.emit(cantidad, puedeMatar)
	vidaActual = maxi(vidaActual - cantidad, 0)
	vidaCambiada.emit(vidaActual)

	if vidaActual == 0:
		morir()


func morir() -> void:
	if muerto:
		return
	super()
	Sonidos.reproducir(Sonidos.MORIR_ENEMIGO)
	if not is_instance_valid(myself):
		return

	if not _tiene_animacion_muerte():
		myself.queue_free()
		return

	_desactivar()
	sprite.play(animacion_muerte)
	await sprite.animation_finished
	if is_instance_valid(myself):
		myself.queue_free()


func _tiene_animacion_muerte() -> bool:
	return is_instance_valid(sprite) and sprite.sprite_frames != null \
		and sprite.sprite_frames.has_animation(animacion_muerte)


func _desactivar() -> void:

	myself.process_mode = Node.PROCESS_MODE_DISABLED

	sprite.process_mode = Node.PROCESS_MODE_PAUSABLE

	myself.remove_from_group(MovimientoEnemigo.GRUPO_ENEMIGOS)

	for nodo in _descendientes(myself):
		if nodo is CollisionShape2D or nodo is CollisionPolygon2D:
			nodo.set_deferred("disabled", true)
		elif nodo is Area2D:
			nodo.set_deferred("monitoring", false)
			nodo.set_deferred("monitorable", false)
		elif nodo is FloatingNumbers:
			nodo.process_mode = Node.PROCESS_MODE_PAUSABLE
		elif ocultar_barra_vida and nodo is Control and nodo.get_parent() == myself:
			(nodo as Control).visible = false


func _descendientes(nodo: Node) -> Array[Node]:
	var lista: Array[Node] = []
	for hijo in nodo.get_children():
		lista.append(hijo)
		lista.append_array(_descendientes(hijo))
	return lista
