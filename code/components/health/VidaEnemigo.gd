class_name VidaEnemigo extends Vida

@export var myself: Node

@export_group("Muerte")
## Animación que se reproduce al morir. Si el sprite no la tiene, el enemigo desaparece al instante.
## Que NO tenga el Loop activado, o no terminará nunca.
@export var animacion_muerte: StringName = &"death"
## Sprite animado del enemigo. Si se deja vacío, se busca en myself.
@export var sprite: AnimatedSprite2D
## Oculta la barra de vida al morir.
@export var ocultar_barra_vida: bool = true


func _ready() -> void:
	super()
	if myself == null:
		myself = get_parent()
	if sprite == null and myself:
		sprite = Components.find_node_by_type(myself, AnimatedSprite2D) as AnimatedSprite2D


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


## Deja al enemigo "muerto" mientras se reproduce la animación:
## sin moverse, sin atacar, sin colisiones y sin contar para la separación.
func _desactivar() -> void:
	# Para todos los scripts del enemigo (movimiento, ataques...)
	myself.process_mode = Node.PROCESS_MODE_DISABLED
	# ...menos el sprite, que tiene que seguir animándose
	sprite.process_mode = Node.PROCESS_MODE_PAUSABLE

	myself.remove_from_group(MovimientoEnemigo.GRUPO_ENEMIGOS)

	for nodo in _descendientes(myself):
		if nodo is CollisionShape2D or nodo is CollisionPolygon2D:
			nodo.set_deferred("disabled", true)
		elif nodo is Area2D:
			nodo.set_deferred("monitoring", false)
			nodo.set_deferred("monitorable", false)
		elif nodo is FloatingNumbers:
			# Que el número del golpe final siga animándose
			nodo.process_mode = Node.PROCESS_MODE_PAUSABLE
		elif ocultar_barra_vida and nodo is Control and nodo.get_parent() == myself:
			(nodo as Control).visible = false


func _descendientes(nodo: Node) -> Array[Node]:
	var lista: Array[Node] = []
	for hijo in nodo.get_children():
		lista.append(hijo)
		lista.append_array(_descendientes(hijo))
	return lista
