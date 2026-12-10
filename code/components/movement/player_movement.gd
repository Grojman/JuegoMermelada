extends MovementController
class_name PlayerMovement

## Sprite animado del jugador. Si se deja vacío, se busca entre los hijos de myself.
@export var animation: AnimatedSprite2D

## Las animaciones se llaman prefijo + dirección, p. ej. "walk_" + "right" = "walk_right".
@export_group("Animaciones")
@export var prefijo_andar: String = "walk_"
@export var prefijo_quieto: String = "idle_"
@export var dir_derecha: String = "right"
@export var dir_izquierda: String = "left"
@export var dir_abajo: String = "down"
@export var dir_arriba: String = "up"

## Última dirección hacia la que se ha movido; se usa para el idle.
var mirando: String


func _ready() -> void:
	super()
	mirando = dir_abajo
	if animation == null:
		animation = Components.find_node_by_type(myself, AnimatedSprite2D) as AnimatedSprite2D


func calculate_direction() -> Vector2:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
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
			# Sin idle para esa dirección: se queda en el primer frame de andar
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
