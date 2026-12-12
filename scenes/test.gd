extends Node
@export var player: Node
@export var death_controller : DeathController
@export var to_shop: ToShop
@export var punto_inicio: Node2D
@export var spawner: EnemySpawner

func _ready() -> void:
	player = GameData.get_player()
	player.reparent(self)
	player.process_mode = Node.PROCESS_MODE_INHERIT
	if spawner == null:
		spawner = Components.find_node_by_type(self, EnemySpawner) as EnemySpawner
	var flecha := Components.find_node_by_type(player, FlechaTienda) as FlechaTienda
	if flecha:
		flecha.position_tienda = to_shop
		flecha.spawner = spawner
		flecha.connect_spawner()
	_colocar_jugador()

	to_shop.player = player
	var vida := Components.find_node_by_type(player, VidaJugador) as VidaJugador
	death_controller.component = vida
	death_controller.start()
	if vida:
		vida.murio.connect(_on_jugador_murio)


func _colocar_jugador() -> void:
	var p := player as Node2D
	if p == null:
		return
	p.global_position = punto_inicio.global_position if punto_inicio else Vector2.ZERO
	var cuerpo := p as CharacterBody2D
	if cuerpo:
		cuerpo.velocity = Vector2.ZERO
	var camara := Components.find_node_by_type(p, Camera2D) as Camera2D
	if camara:
		camara.reset_smoothing()


func _on_jugador_murio() -> void:
	if is_instance_valid(player):
		player.process_mode = Node.PROCESS_MODE_DISABLED


func _process(_delta: float) -> void:
	if Input.is_key_pressed(KEY_SPACE):
		GameData.save_player(player)
		get_tree().change_scene_to_file("res://scenes/area_tienda.tscn")
