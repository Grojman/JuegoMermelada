extends MovementController
class_name PlayerMovement

## Sprite animado del jugador. Si se deja vacío, se busca entre los hijos de myself.
@export var animation: AnimatedSprite2D

@export_group("Animaciones")
@export var anim_derecha: StringName = &"walk_right"
@export var anim_izquierda: StringName = &"walk_left"
@export var anim_abajo: StringName = &"walk_down"
@export var anim_arriba: StringName = &"walk_up"
## Animación cuando está quieto. Si se deja vacía, se para en el primer frame de la última animación.
@export var anim_quieto: StringName = &""


func _ready() -> void:
	super()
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
		if anim_quieto != &"" and animation.sprite_frames.has_animation(anim_quieto):
			animation.play(anim_quieto)
		else:
			animation.stop()
			animation.frame = 0
		return

	var nombre: StringName
	if absf(direction.x) > absf(direction.y):
		nombre = anim_derecha if direction.x > 0 else anim_izquierda
	else:
		nombre = anim_abajo if direction.y > 0 else anim_arriba

	if animation.sprite_frames.has_animation(nombre):
		animation.play(nombre)
