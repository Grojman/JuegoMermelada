extends Sprite2D
class_name FlechaTienda
@export var position_tienda: Node2D
@export var spawner: EnemySpawner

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
