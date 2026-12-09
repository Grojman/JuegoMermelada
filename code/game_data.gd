extends Node
class_name GameData

static var used_modifiers: Array[bool] = []
static var player: Node
static var hider: Node = Node.new()

static var oleada_actual: int = 0

static func reiniciar() -> void:
	used_modifiers.clear()
	oleada_actual = 0

static func save_player(p: Node):
	player = p
	player.reparent(hider)
