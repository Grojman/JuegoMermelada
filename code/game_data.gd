extends Node
class_name GameData

static var used_modifiers: Array[bool] = []
static var player: Node
static var hider: Node = Node.new()

static func save_player(p: Node):
	player = p
	player.reparent(hider)
