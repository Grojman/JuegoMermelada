class_name LifeRueda extends Node2D

@export var rueda: Node2D
@export var objective: Node

@export var grados_vida_completa: float = 360.0
@export var sentido_horario: bool = true

@export var vida_label: Label
@export_group("Animación")
@export var duracion_giro: float = 0.35
@export var transicion: Tween.TransitionType = Tween.TRANS_BACK

@export_group("Temblor en negativo")
@export var temblor_min: float = 1.0
@export var temblor_max: float = 3.0


var vida: Vida
var tween_giro: Tween
var posicion_base: Vector2
var temblando: bool = false


func _ready() -> void:
	if rueda == null:
		for hijo in get_children():
			if hijo is Sprite2D or hijo is AnimatedSprite2D:
				rueda = hijo
				break
	if rueda == null:
		push_warning("LifeRueda: no hay ningún sprite que girar")
		return

	if objective:
		vida = Components.find_node_by_type(objective, Vida) as Vida
	else:
		vida = Components.find_in_ancestors(self, Vida) as Vida
	if vida == null:
		push_warning("LifeRueda: no se ha encontrado ningún componente Vida")
		return

	rueda.rotation = 0.0
	posicion_base = rueda.position
	vida.vidaCambiada.connect(_on_vida_cambiada)
	vida.vidaCambiada.connect(_update_label)
	(vida as VidaJugador).perdioVidaMaxima.connect(_update_label)
	_update_label(null)

func _update_label(_a) -> void:
	vida_label.text = str(vida.vidaActual) + " / " + str(vida.vidaMaxima)

func _process(_delta: float) -> void:
	var jugador := vida as VidaJugador
	if jugador == null or not is_instance_valid(rueda):
		return

	if jugador.enNegativo and not jugador.muerto:
		temblando = true
		var urgencia := 0.0
		if jugador.tiempoMaximoNegativo > 0.0:
			urgencia = clampf(1.0 - jugador.tiempoDeVida / jugador.tiempoMaximoNegativo, 0.0, 1.0)
		var intensidad := lerpf(temblor_min, temblor_max, urgencia)
		var desplazamiento := Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * intensidad
		rueda.position = posicion_base + desplazamiento.round()
	elif temblando:
		temblando = false
		rueda.position = posicion_base


func _angulo_para(vida_actual: int) -> float:
	if vida.vidaMaxima <= 0:
		return 0.0
	var perdido := 1.0 - float(vida_actual) / float(vida.vidaMaxima)
	var grados := perdido * grados_vida_completa
	return deg_to_rad(grados if sentido_horario else -grados)


func _on_vida_cambiada(vida_actual: int) -> void:
	if tween_giro and tween_giro.is_valid():
		tween_giro.kill()
	tween_giro = create_tween().set_trans(transicion).set_ease(Tween.EASE_OUT)
	tween_giro.tween_property(rueda, "rotation", _angulo_para(vida_actual), duracion_giro)
