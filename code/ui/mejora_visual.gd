extends Control
class_name MejoraCard

@export var modificador: Modifier
@export var player: Node
@export var titulo: Label
@export var descripcion: Label
@export var coste: Label

signal escogido()

# Called when the node enters the scene tree for the first time.
func _ready():
	titulo.text = modificador.titulo
	descripcion.text = modificador.descripcion
	coste.text = "%+d" % -modificador.coste_vida + " max health"

func _gui_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MouseButton.MOUSE_BUTTON_LEFT:
			var vida: VidaJugador = Components.find_node_by_type(player, VidaJugador) as VidaJugador
			vida.vidaMaxima -= modificador.coste_vida
			escogido.emit()
