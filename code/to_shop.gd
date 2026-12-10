extends Area2D
class_name ToShop

@export var player: Node
@export var spawner: EnemySpawner

var activado: bool = false


func _ready() -> void:
	_set_activa(false)
	body_entered.connect(_on_body_entered)

	if spawner == null:
		spawner = Components.find_node_by_type(get_tree().root, EnemySpawner) as EnemySpawner
	if spawner == null:
		push_warning("to_shop: no se ha encontrado ningún EnemySpawner")
		return
	spawner.oleada_terminada.connect(_on_oleada_terminada)


func _on_oleada_terminada(_numero: int) -> void:
	_set_activa(true)


func _set_activa(activa: bool) -> void:
	visible = activa
	set_deferred("monitoring", activa)


func _on_body_entered(body: Node2D) -> void:
	if activado or not body.is_in_group("jugador"):
		return
	activado = true 
	player = body
	to_shop.call_deferred()


func to_shop() -> void:
	GameData.save_player(player)
	get_tree().change_scene_to_file("res://scenes/area_tienda.tscn")
