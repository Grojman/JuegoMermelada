extends Node2D

@export var trigger: Area2D
@export var label: Label
@export var menu: Control
@export var options_container : Control
var player_in: bool = false
var shop_loaded: bool = false
var shop_showed: bool = false
var closed: bool = false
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
	IncreaseDistanciaArma.new()
]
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
	update_label()

func _on_body(body: Node2D):
	player_in = _is_player(body)
	update_label()

func update_label():
	label.visible = player_in and not closed

func _show_shop():
	var tween = create_tween()

	tween.tween_property(
		menu,
		"position:y",
		0,
		show_duration
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished
	shop_showed = true

func hide_shop():
	var tween = create_tween()

	tween.tween_property(
		menu,
		"position:y",
		get_viewport_rect().size.y,
		show_duration
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	await tween.finished
	shop_showed = false

func close_shop():
	hide_shop()
	closed = true

func _load_shop():
	# hay que crear opciones dentro de la tienda para que cuando se elija uno pues eso
	for i in options_container.get_children():
		i.queue_free()
	for a in range(options_amount):
		var opcion = randi_range(0, all_the_foking_modifieres.size() - 1)
		while GameData.used_modifiers[opcion]:
			if opcion == all_the_foking_modifieres.size() -1:
				opcion = 0
			else:
				opcion += 1
		var visual: MejoraCard = MODIFIER_SCENE.instantiate()
		visual.modificador = all_the_foking_modifieres[opcion]
		visual.desactivado = player_vida.vidaMaxima <= visual.modificador.coste_vida
		visual.player = player
		visual.escogido.connect(close_shop)
		print('Nueva opcion')
		options_container.add_child(visual)
		if visual.modificador.appear_once:
			GameData.used_modifiers[opcion] = true
		used_this_time.append(opcion)
	var curar: MejoraCard = MODIFIER_SCENE.instantiate()
	curar.modificador = the_foking_heal_modifier
	curar.player = player
	curar.escogido.connect(close_shop)
	options_container.add_child(curar)
	shop_loaded = true
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_key_pressed(KEY_E) and player_in and not closed:
		if not shop_loaded:
			_load_shop()
		_show_shop()
	else:
		if Input.is_key_pressed(KEY_ESCAPE) and shop_showed:
			hide_shop()
