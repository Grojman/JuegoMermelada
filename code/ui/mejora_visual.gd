extends Control
class_name MejoraCard

@export var modificador: Modifier
@export var player: Node
@export var titulo: Label
@export var descripcion: Label
@export var coste: Label
var desactivado: bool =  false

signal escogido()

# Called when the node enters the scene tree for the first time.
func _ready():
	titulo.text = modificador.titulo
	descripcion.text = modificador.descripcion
	coste.text = "%+d" % -modificador.coste_vida + " max health"
	if desactivado:
		modulate.a = 0.5

func _gui_input(event):
	if event is InputEventMouseButton and not desactivado:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
			var vida: VidaJugador = Components.find_node_by_type(player, VidaJugador) as VidaJugador
			vida.quitar_vida_maxima(modificador.coste_vida)
			escogido.emit()
