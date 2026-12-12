class_name DeathController
extends Node2D

@export var component : VidaJugador
@export var death_panel : Panel
@export var warnings: Control
@export var warnings_amount: float = 30
var running: bool = false
var warning_sprite = preload("res://assets/ui/derrota/warning_1.png")
var warning_window_sprite = preload("res://assets/ui/derrota/warning_window.png")
var warning_window_frames: SpriteFrames
var warning_sprite_frames: SpriteFrames
var timer: Timer

func start() -> void:
	death_panel.modulate.a = 0.0
	death_panel.visible = false
	component.murio.connect(_show_death_panel)
	component.entroEnNegativo.connect(add_warnings)
	component.salioDeNegativo.connect(_recover_screen)
	warning_sprite_frames = _build_frames(warning_sprite, 9, 12.0, true)
	warning_window_frames = _build_frames(warning_window_sprite, 19, 10.0, true)


func add_warnings():
	for i in range(20):
		if not component.enNegativo:
			return
		add_warning()
		print('a')
		await get_tree().create_timer(2 / (log(i) + 1)).timeout

func add_warning():
	warnings.add_child(create_sprite(warning_sprite_frames))

func _recover_screen():
	if running:
		return
	for i in warnings.get_children():
		i.queue_free()

func _cover_screen_with_warnings():
	timer.start()
	
func _show_death_panel() -> void:
	if running:
		return
	running = true
	
	var warning_frames := warning_window_frames

	for i in range(warnings_amount):
		warnings.add_child(create_sprite(warning_frames))
		await get_tree().create_timer(0.1).timeout
	
	var tween = create_tween()
	death_panel.visible = true
	tween.tween_property(
		death_panel,
		"modulate:a",
		1.0,
		0.5
	)
	
	await tween.finished
	
	(death_panel as DeathScreen).appear()
func _build_frames(sheet: Texture2D, hframes: int, fps: float, loop: bool) -> SpriteFrames:
		var frames := SpriteFrames.new()   # comes with a "default" animation
		frames.set_animation_speed("default", fps)
		frames.set_animation_loop("default", loop)

		var w := sheet.get_width() / hframes
		var h := sheet.get_height()
		for i in hframes:
			var atlas := AtlasTexture.new()
			atlas.atlas = sheet
			atlas.region = Rect2(i * w, 0, w, h)
			frames.add_frame("default", atlas)
		return frames

@export var grosor_borde: float = 120.0  # px desde el borde hacia dentro

func _posicion_en_borde() -> Vector2:
	var tam := get_viewport_rect().size
	var g := minf(grosor_borde, minf(tam.x, tam.y) / 2.0)
	match randi() % 4:
		0: # arriba
			return Vector2(randf_range(0, tam.x), randf_range(0, g))
		1: # abajo
			return Vector2(randf_range(0, tam.x), randf_range(tam.y - g, tam.y))
		2: # izquierda
			return Vector2(randf_range(0, g), randf_range(0, tam.y))
		_: # derecha
			return Vector2(randf_range(tam.x - g, tam.x), randf_range(0, tam.y))

func create_sprite(frames: SpriteFrames) -> AnimatedSprite2D:
	var sprite := AnimatedSprite2D.new()
	sprite.sprite_frames = frames   # ← the missing piece
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST  # crisp pixel art
	if frames == warning_sprite_frames:
		sprite.position = _posicion_en_borde()
	else: 
		sprite.position = Vector2(
				randf_range(0, get_viewport_rect().size.x),
				randf_range(0, get_viewport_rect().size.y))
	sprite.play("default")
	sprite.scale *= 3
	return sprite
