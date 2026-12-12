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

func _gui_input(event):
	if event is InputEventMouseButton and not desactivado:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT and event.pressed:
			var vida: VidaJugador = Components.find_node_by_type(player, VidaJugador) as VidaJugador
			vida.quitar_vida_maxima(modificador.coste_vida)
			escogido.emit()
