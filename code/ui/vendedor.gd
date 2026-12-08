extends Node2D

@export var trigger: Area2D
@export var label: Label
@export var menu: Control
var player_in: bool = false
var shop_loaded: bool = false
var shop_showed: bool = false
@export var show_duration: float = 2

func _ready():
	trigger.body_entered.connect(_on_body)
	trigger.body_exited.connect(_on_body_leave)
	menu.position.y = get_viewport_rect().size.y

func _is_player(node: Node2D) -> bool:
	return true

func _on_body_leave(body: Node2D):
	player_in = not _is_player(body)
	update_label()

func _on_body(body: Node2D):
	player_in = _is_player(body)
	update_label()

func update_label():
	label.visible = player_in

func _show_shop():
	var tween = create_tween()

	tween.tween_property(
		self,
		"position:y",
		0,
		show_duration
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished
	shop_showed = true

func hide_shop():
	var tween = create_tween()

	tween.tween_property(
		self,
		"position:y",
		get_viewport_rect().size.y,
		show_duration
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	await tween.finished
	
	shop_showed = false


func _load_shop():
	# hay que crear opciones dentro de la tienda para que cuando se elija uno pues eso
	shop_loaded = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_key_pressed(KEY_E) and player_in:
		if not shop_loaded:
			_load_shop()
		_show_shop()
	else:
		if Input.is_key_pressed(KEY_ESCAPE) and shop_showed:
			hide_shop()
