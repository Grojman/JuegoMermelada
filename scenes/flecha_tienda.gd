extends Sprite2D
class_name FlechaTienda
@export var position_tienda: Node2D
@export var spawner: EnemySpawner
@export var amplitud_vaiven: float = 6.0
@export var velocidad_vaiven: float = 5.0

var _tiempo_vaiven: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false
	

func connect_spawner():
	if spawner == null:
		push_warning("FlechaTienda: spawner es null, no se conecta oleada_terminada")
		return
	if not spawner.oleada_terminada.is_connected(show_flecha):
		spawner.oleada_terminada.connect(show_flecha)


func show_flecha(_numero: int = 0):
	visible = true
func hide_flecha():
	visible = false

func _process(delta: float) -> void:
	if position_tienda == null:
		return
	look_at(position_tienda.global_position)
	_tiempo_vaiven += delta
	offset.x = sin(_tiempo_vaiven * velocidad_vaiven) * amplitud_vaiven
