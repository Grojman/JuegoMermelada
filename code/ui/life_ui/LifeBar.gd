extends Control

@export var life_bar: Range
@export var secondary_life_bar: Range

@export var objective: Node

@export var retraso_secundaria: float = 0.5
@export var duracion_secundaria: float = 0.4

@export_group("Vida negativa")
@export var negative_bar: Range
@export var duracion_negativa: float = 0.35

var vida: Vida
var tween_secundaria: Tween
var tween_negativa: Tween


func _ready() -> void:
	if objective:
		vida = Components.find_node_by_type(objective, Vida) as Vida
	else:
		vida = Components.find_in_ancestors(self, Vida) as Vida
	if vida == null:
		push_warning("LifeBar: no se ha encontrado ningún componente Vida")
		return

	life_bar.max_value = vida.vidaMaxima
	life_bar.value = vida.vidaMaxima
	secondary_life_bar.max_value = vida.vidaMaxima
	secondary_life_bar.value = vida.vidaMaxima
	if negative_bar:
		negative_bar.max_value = vida.vidaMaxima
		negative_bar.value = 0

	vida.vidaCambiada.connect(_on_vida_cambiada)


func _on_vida_cambiada(vida_actual: int) -> void:
	_actualizar_negativa(vida_actual)

	life_bar.value = vida_actual

	if tween_secundaria and tween_secundaria.is_valid():
		tween_secundaria.kill()

	if vida_actual >= secondary_life_bar.value:
		secondary_life_bar.value = vida_actual
		return

	tween_secundaria = create_tween()
	tween_secundaria.tween_property(secondary_life_bar, "value", vida_actual, duracion_secundaria) \
		.set_delay(retraso_secundaria)


func _actualizar_negativa(vida_actual: int) -> void:
	if negative_bar == null:
		return
	if tween_negativa and tween_negativa.is_valid():
		tween_negativa.kill()
	var objetivo := maxi(0, -vida_actual)
	tween_negativa = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween_negativa.tween_property(negative_bar, "value", objetivo, duracion_negativa)
