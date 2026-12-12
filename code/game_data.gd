extends Node
class_name GameData

static var used_modifiers: Array[bool] = []
static var player: Node
static var hider: Node = Node.new()
static var player_prefab = preload("res://scenes/player.tscn")

static var oleada_actual: int = 0

static func get_player() -> Node:
	if player == null:
		player = player_prefab.instantiate()
		hider.add_child(player)
	return player

static func reiniciar() -> void:
	used_modifiers.clear()
	oleada_actual = 0
	if is_instance_valid(player):
		player.queue_free()
	player = null

static func save_player(p: Node):
	player = p
	player.reparent(hider)
	(Components.find_node_by_type(player, FlechaTienda) as FlechaTienda).hide_flecha()
