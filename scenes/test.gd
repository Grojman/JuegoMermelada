extends Node
@export var player: Node
@export var death_controller : DeathController
@export var to_shop: ToShop

func _ready() -> void:
	player = GameData.get_player()
	player.reparent(self)
	to_shop.player = player
	death_controller.component = Components.find_node_by_type(player, VidaJugador) as VidaJugador
	death_controller.start()

func _process(delta: float) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		GameData.save_player(player)
		get_tree().change_scene_to_file("res://scenes/area_tienda.tscn")
