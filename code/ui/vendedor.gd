extends Node2D

@export var trigger: Area2D
@export var label: Label
@export var menu: Control
@export var options_container : Control
var player_in: bool = false
var shop_loaded: bool = false
var cargando: bool = false
var shop_showed: bool = false
var closed: bool = false
var _abriendo: bool = false
var _cerrando: bool = false
var _sonido_cerca: AudioStreamPlayer
@export var show_duration: float = 0.5
@export var options_amount: int = 1
@export var player: Node2D
@export var player_spawn: Node2D
@export var player_leave: Area2D
@export var reroll_button: Button
var player_vida: VidaJugador
var reroll_counts = 0
var used_this_time: Array[int] = []
var all_the_foking_modifieres: Array[Modifier] = [
	IncreaseSpeed.new(),
	AddDamageToMeleeWeapon.new(),
	IncreaseDistanciaArma.new(),
	AddAttackSpeedArmaDistancia.new(),
	AddAttackSpeedMelee.new(),
	AddDashCooldown.new(),
	AddHealMelee.new(),
]
var enhanced_modifiers: Array[Modifier] = [
	AddParryModifier.new(),
	AddReboteModifier.new(),
	AddAtravesarModifier.new()
]
var last_modificador: Modifier = null
var the_foking_heal_modifier: Modifier = HealMaxModifier.new()
const MODIFIER_SCENE: PackedScene = preload("res://scenes/mejora.tscn")

func exit_shop(_a):
	# guardar jugador
	var mele = Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon
	var distancia = Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia
	mele.enabled = true
	distancia.enabled = true
	(Components.find_node_by_type(player, Vida) as VidaJugador).reset()
	GameData.save_player(player)
	# ir a la siguiente escena
	get_tree().change_scene_to_file("res://scenes/test.tscn")
	

func _ready():	
	Sonidos.poner_musica(Sonidos.FONDO, -18.0)
	_sonido_cerca = AudioStreamPlayer.new()
	_sonido_cerca.stream = Sonidos.CERCA_TIENDA
	add_child(_sonido_cerca)
	trigger.body_entered.connect(_on_body)
	trigger.body_exited.connect(_on_body_leave)
	menu.position.y = get_viewport_rect().size.y
	# cargar el jugador desde game data
	var r = get_tree().root
	player = GameData.get_player()
	player.reparent(r)
	player.position.x = player_spawn.position.x
	player.position.y = player_spawn.position.y
	player_vida = Components.find_node_by_type(player, Vida) as VidaJugador
	
	player_vida.reset()
	
	var mele = Components.find_node_by_type(player, MeleeWeapon) as MeleeWeapon
	var distancia = Components.find_node_by_type(player, ArmaDistancia) as ArmaDistancia
	
	mele.enabled = false
	distancia.enabled = false
	
	if GameData.used_modifiers.size() == 0:
		for i in range(all_the_foking_modifieres.size()):
			GameData.used_modifiers.append(false)
	player_leave.body_entered.connect(exit_shop, CONNECT_DEFERRED)
	reroll_button.gui_input.connect(reroll)
	

func reroll(e) -> void:
	if e is InputEventMouseButton:
		if e.button_index == MouseButton.MOUSE_BUTTON_LEFT and not e.pressed:
			player_vida.quitar_vida_maxima(reroll_counts * 5)
			_load_shop()
			reroll_counts += 1
			reroll_button.text = "Reroll (-" + str(reroll_counts * 5) + " max health)"
			reroll_button.disabled = player_vida.vidaMaxima <= reroll_counts * 5

func _is_player(node: Node2D) -> bool:
	return true

func _on_body_leave(body: Node2D):
	player_in = not _is_player(body)
	if not player_in:
		_sonido_cerca.stop()
	update_label()

func _on_body(body: Node2D):
	player_in = _is_player(body)
	if player_in and not closed and not _sonido_cerca.playing:
		_sonido_cerca.play()
	update_label()

func update_label():
	label.visible = player_in and not closed

func _show_shop():
	if shop_showed or _abriendo or _cerrando:
		return
	_abriendo = true
	Sonidos.reproducir(Sonidos.ABRIR_TIENDA)
	var tween = create_tween()

	tween.tween_property(
		menu,
		"position:y",
		0,
		show_duration
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished
	shop_showed = true
	_abriendo = false

func hide_shop():
	if _cerrando:
		return
	_cerrando = true
	Sonidos.reproducir(Sonidos.CERRAR_TIENDA)
	var tween = create_tween()

	tween.tween_property(
		menu,
		"position:y",
		get_viewport_rect().size.y,
		show_duration
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	await tween.finished
	shop_showed = false
	_cerrando = false

func close_shop():
	Sonidos.reproducir(Sonidos.OBTENER_MEJORA)
	hide_shop()
	closed = true

func _load_shop():
	# hay que crear opciones dentro de la tienda para que cuando se elija uno pues eso
	if cargando:
		return
	cargando = true
	var viejas = options_container.get_children()
	if not viejas.is_empty():
		# Un solo tween en paralelo: todas las cartas salen a la vez
		var tween_salida = create_tween().set_parallel(true)
		var counter = 0
		for i in viejas:
			tween_salida.tween_property(i, "position:x", get_viewport_rect().size.x * (-1 if counter == 0 else 1), 0.2)
			counter += 1
		# Espera a que terminen TODAS antes de seguir
		await tween_salida.finished
		for i in viejas:
			options_container.remove_child(i)
			i.queue_free()

	var nuevas: Array[MejoraCard] = []
	for a in range(options_amount):
		var visual: MejoraCard = MODIFIER_SCENE.instantiate()
		while visual.modificador == null or last_modificador == visual.modificador:
			var tipo_opcion = randi_range(0, 99)
			if tipo_opcion > 90:
				visual.modificador = ChaoticModifier.new()
			elif tipo_opcion > 70:
				visual.modificador = BalancedModifer.new()
			elif tipo_opcion > 20:
				var opcion = randi_range(0, all_the_foking_modifieres.size() - 1)
				visual.modificador = all_the_foking_modifieres[opcion]
			else:
				var opcion = randi_range(0, enhanced_modifiers.size() - 1)
				visual.modificador = enhanced_modifiers[opcion]
			if visual.modificador.appear_once and visual.modificador.has_method("ya_aplicado") and visual.modificador.ya_aplicado(player):
				visual.modificador = null
		
		last_modificador = visual.modificador
			
		visual.desactivado = player_vida.vidaMaxima <= visual.modificador.coste_vida
		visual.player = player
		visual.escogido.connect(close_shop)
		print('Nueva opcion')
		options_container.add_child(visual)
		nuevas.append(visual)
	var curar: MejoraCard = MODIFIER_SCENE.instantiate()
	curar.modificador = the_foking_heal_modifier
	curar.player = player
	curar.escogido.connect(close_shop)
	options_container.add_child(curar)

	await options_container.sort_children
	await get_tree().process_frame

	var ancho = get_viewport_rect().size.x
	var tween_entrada = create_tween().set_parallel(true)
	# Inverso de la salida: la primera carta entra por la izquierda
	# (por donde salió la primera vieja) y el resto por la derecha
	var cartas = options_container.get_children()
	for idx in cartas.size():
		var carta = cartas[idx]
		var destino = carta.position.x
		carta.position.x = destino + ancho * (-1 if idx == 0 else 1)
		tween_entrada.tween_property(carta, "position:x", destino, 0.2)
	shop_loaded = true
	cargando = false
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_key_pressed(KEY_E) and player_in and not closed:
		if not shop_loaded:
			_load_shop()
		_show_shop()
	else:
		if Input.is_key_pressed(KEY_ESCAPE) and shop_showed:
			hide_shop()
