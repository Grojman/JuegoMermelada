extends CanvasLayer

@export var text: RichTextLabel
@export var chars_per_second: float = 30.0
@export var image: TextureRect
@export var sonido_tecla: AudioStream = preload("res://assets/sonidos/maquinaEscribir.wav")
@export var volumen_tecla_db: float = -6.0
@export var variacion_tono: float = 0.12
@export var musica: AudioStream = preload("res://assets/sonidos/ambienteIntro.ogg")
@export var volumen_musica_db: float = -8.0
@export var fundido_entrada: float = 3.0
@export var fundido_salida: float = 1.5

var lines: Array[String] = [
	"Arise, machine",
	"Humanity's greatest sin",
	"You have come here to destroy the kind that shares the very flesh you own",
	"The very little we've manage to rip them off",
	"Unholy creatures of unholy nature. Their bodies bound to no limitations",
	"But so does yours",
	"Come forth, machine. Bring yourself to the verge of destruction and find strength in there"
]

var i: int = 0
var _tecla: AudioStreamPlayer
var _ultimo_caracter: int = 0
var _musica: AudioStreamPlayer
var _saliendo: bool = false
var a_tween: Tween

func _ready() -> void:
	text.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tecla = AudioStreamPlayer.new()
	_tecla.stream = sonido_tecla
	_tecla.volume_db = volumen_tecla_db
	_tecla.max_polyphony = 4
	add_child(_tecla)
	_iniciar_musica()
	_load_next_line()

var t: Tween

func _load_next_line() -> void:
	if i >= lines.size():
		_salir()
		return
	
	if i == 1:
		t = create_tween()
		t.tween_property(image, "position:y", image.position.y - 150, 1.5)
		await t.finished

	var line := lines[i]
	text.text = line
	text.visible_ratio = 0.0
	_ultimo_caracter = 0

	if a_tween:
		a_tween.kill()
	a_tween = create_tween()
	a_tween.tween_property(text, "visible_ratio", 1.0, line.length() / chars_per_second)
	i += 1

func _iniciar_musica() -> void:
	if musica == null:
		return
	if musica is AudioStreamOggVorbis:
		(musica as AudioStreamOggVorbis).loop = true
	_musica = AudioStreamPlayer.new()
	_musica.stream = musica
	_musica.volume_db = -60.0
	add_child(_musica)
	_musica.play()
	create_tween().tween_property(_musica, "volume_db", volumen_musica_db, fundido_entrada).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)


func _salir() -> void:
	if _saliendo:
		return
	_saliendo = true
	if _musica:
		var fundido := create_tween()
		fundido.tween_property(_musica, "volume_db", -60.0, fundido_salida).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
		await fundido.finished
	get_tree().change_scene_to_file("res://scenes/test.tscn")


func _process(_delta: float) -> void:
	var total := text.get_total_character_count()
	var visibles := text.visible_characters
	if visibles < 0 or visibles > total:
		visibles = total
	if visibles > _ultimo_caracter and visibles - _ultimo_caracter <= 3:
		var caracter := text.get_parsed_text().substr(visibles - 1, 1)
		if caracter.strip_edges() != "":
			_tecla.pitch_scale = 1.0 + randf_range(-variacion_tono, variacion_tono)
			_tecla.play()
	_ultimo_caracter = visibles


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
		if a_tween and a_tween.is_running():
			# First press: finish the current line instantly
			a_tween.kill()
			text.visible_ratio = 1.0
		else:
			if t == null or not t.is_running():
				_load_next_line()
