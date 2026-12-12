extends Control
class_name MejoraCard

@export var modificador: Modifier
@export var player: Node
@export var titulo: Label
@export var descripcion: Label
@export var coste: Label
@export var imagen: TextureRect
var desactivado: bool =  false

signal escogido()
@export var altura_hover: float = 20.0
@export var duracion_hover: float = 0.15

var _hover_tween: Tween
var _y_base: float

# Called when the node enters the scene tree for the first time.
func _ready():
	titulo.text = modificador.titulo
	descripcion.text = modificador.descripcion
	if modificador is BalancedModifer:
		for i in modificador.chosen_modifiers:
			descripcion.text += i.descripcion +"\n"
	elif modificador is ChaoticModifier:
		for i in modificador.chosen_modifiers:
			descripcion.text += i.descripcion +"\n"
	coste.text = "%+d" % -modificador.coste_vida + " max health"
	if modificador is BalancedModifer or modificador is ChaoticModifier:
		imagen.material = imagen.material.duplicate()
		imagen.texture = load(modificador.chosen_modifiers[0].ruta_imagen)
		(imagen.material as ShaderMaterial).set_shader_parameter("segunda_textura", load(modificador.chosen_modifiers[1].ruta_imagen))
		(imagen.material as ShaderMaterial).set_shader_parameter("usar_segunda", true)
		if modificador is ChaoticModifier:
			(imagen.material as ShaderMaterial).set_shader_parameter("oscuridad", 0.4)
	else:
		imagen.texture = load(modificador.ruta_imagen)
	if desactivado:
		modulate.a = 0.5
	mouse_entered.connect(_on_hover.bind(true))
	mouse_exited.connect(_on_hover.bind(false))

func _on_hover(entrando: bool) -> void:
	if desactivado:
		return
	# Guarda la Y de reposo solo cuando la carta está quieta.
	# Si la guardases a mitad de animación, la carta "derivaría" hacia arriba.
	if _hover_tween == null or not _hover_tween.is_running():
		if entrando:
			_y_base = position.y

		# Cancela la animación anterior para que no se peleen dos tweens
	if _hover_tween and _hover_tween.is_valid():
		_hover_tween.kill()

	var destino := _y_base - altura_hover if entrando else _y_base
	_hover_tween = create_tween()
	_hover_tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_hover_tween.tween_property(self, "position:y", destino, duracion_hover)

func _gui_input(event):
	if event is InputEventMouseButton and not desactivado:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
			var vida: VidaJugador = Components.find_node_by_type(player, VidaJugador) as VidaJugador
			vida.quitar_vida_maxima(modificador.coste_vida)
			# The shop scene has no EnemySpawner; no modifier uses it
			modificador.modify(player, null)
			escogido.emit()
