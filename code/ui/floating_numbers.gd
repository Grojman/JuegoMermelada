
extends Control
class_name FloatingNumbers


@export var vida: Vida
@export var duration: float = 1.0
@export var size_value_ratio: float = 1.5
@export var height_mov: float = 20.0
@export var wave_amplitude: float = 10.0
@export var wave_frequency: float = 2.0
@export var floating_font: Font

@export var tam_min: int = 12
@export var tam_max: int = 48

func _ready():
	vida.dañoRecibido.connect(crear_numero)

	if vida == null:
		vida = Components.find_node_by_type(get_parent(), Vida) as Vida
	if vida == null:
		return


func crear_numero(valor: float, _mata: bool = false) -> void:
	var numero: Label = _fabricar_numero(valor, _mata)

	add_child(numero)

	var initial_position = numero.position

	var floating_tween = create_tween()

	floating_tween.tween_method(
		func(progress: float):
			update_effect(numero, initial_position, progress),
		0.0,
		1.0,
		duration
	)

	floating_tween.tween_callback(numero.queue_free)


func update_effect(numero: Label, initial_position: Vector2, progress: float) -> void:
	numero.position.y = initial_position.y - height_mov * progress

	numero.position.x = initial_position.x + sin(
		progress * wave_frequency * TAU
	) * wave_amplitude

	numero.modulate.a = 1.0 - progress


func _fabricar_numero(valor: float, mata: bool) -> Label:
	var numero: Label = Label.new()

	numero.text = str(valor)
	if mata:
		numero.add_theme_color_override("font_color", Color(1, 0, 0))
	else:
		numero.add_theme_color_override("font_color", Color(0, 0, 1))
	var tamano := clampi(int(valor * size_value_ratio), tam_min, tam_max)
	numero.add_theme_font_size_override("font_size", tamano)
	numero.add_theme_font_override("font", floating_font)

	return numero
