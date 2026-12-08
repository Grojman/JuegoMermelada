extends Control

@export var life_bar: ProgressBar
@export var secondary_life_bar: ProgressBar
## Nodo que tiene el componente Vida. Si se deja vacío, se usa el padre.
@export var objective: Node

## Segundos que espera la barra secundaria antes de empezar a bajar.
@export var retraso_secundaria: float = 0.5
## Segundos que tarda la barra secundaria en bajar hasta la vida actual.
@export var duracion_secundaria: float = 0.4

var vida: Vida
var tween_secundaria: Tween


func _ready() -> void:
	if objective == null:
		objective = get_parent()
	vida = Components.find_node_by_type(objective, Vida) as Vida
	if vida == null:
		push_warning("LifeBar: no se ha encontrado ningún componente Vida en '%s'" % objective.name)
		return

	# Se usa vidaMaxima porque el _ready de la vida puede no haberse ejecutado aún
	life_bar.max_value = vida.vidaMaxima
	life_bar.value = vida.vidaMaxima
	secondary_life_bar.max_value = vida.vidaMaxima
	secondary_life_bar.value = vida.vidaMaxima

	vida.vidaCambiada.connect(_on_vida_cambiada)


func _on_vida_cambiada(vida_actual: int) -> void:
	# La barra delantera cambia de golpe
	life_bar.value = vida_actual

	# Si llega otro cambio mientras la secundaria se mueve, se reinicia la animación
	if tween_secundaria and tween_secundaria.is_valid():
		tween_secundaria.kill()

	if vida_actual >= secondary_life_bar.value:
		# Curación: la secundaria sube de golpe con la delantera
		secondary_life_bar.value = vida_actual
		return

	# Daño: la secundaria espera y luego baja hasta la vida actual
	tween_secundaria = create_tween()
	tween_secundaria.tween_property(secondary_life_bar, "value", vida_actual, duracion_secundaria) \
		.set_delay(retraso_secundaria)
