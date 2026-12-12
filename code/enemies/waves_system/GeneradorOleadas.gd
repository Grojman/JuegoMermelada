class_name GeneradorOleadas extends Resource

@export var costes: Dictionary[PackedScene, int] = {}
@export var pesos: Dictionary[PackedScene, float] = {}
@export var patrones: Array[PatronSpawn] = []

@export_group("Dificultad")
@export var presupuesto_inicial: int = 10
@export var presupuesto_por_oleada: int = 4
@export var crecimiento_cuadratico: float = 0.0
@export var max_enemigos_por_grupo: int = 30

@export_group("Grupos")
@export var grupos_min: int = 1
@export var grupos_max: int = 4
@export var oleadas_por_grupo_extra: int = 2
@export var separacion_grupos: float = 5.0
@export var variacion_separacion: float = 2.0


func generar(numero: int) -> Wave:
	var oleada := Wave.new()
	var cantidad_grupos := clampi(grupos_min + floori(float(numero) / maxi(1, oleadas_por_grupo_extra)), grupos_min, grupos_max)
	var presupuesto_total := presupuesto_inicial + presupuesto_por_oleada * numero + roundi(crecimiento_cuadratico * numero * numero)
	var presupuesto_grupo := maxi(1, floori(float(presupuesto_total) / cantidad_grupos))

	for i in cantidad_grupos:
		var seleccion := SeleccionPresupuesto.new()
		seleccion.costes = costes
		seleccion.pesos = pesos
		seleccion.presupuesto = presupuesto_grupo
		seleccion.max_enemigos = max_enemigos_por_grupo

		var grupo := WaveGroup.new()
		grupo.enemies = seleccion
		grupo.patron = _elegir_patron()
		if i > 0:
			grupo.retraso_inicio = maxf(0.0, i * separacion_grupos + randf_range(-variacion_separacion, variacion_separacion))
		oleada.groups.append(grupo)

	return oleada


func _elegir_patron() -> PatronSpawn:
	var validos := patrones.filter(func(p): return p != null)
	if validos.is_empty():
		return PatronGoteo.new()
	return validos.pick_random()
