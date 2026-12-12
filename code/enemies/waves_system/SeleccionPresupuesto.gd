class_name SeleccionPresupuesto extends SelectionEnemies

@export var costes: Dictionary[PackedScene, int] = {}
@export var pesos: Dictionary[PackedScene, float] = {}
@export var presupuesto: int = 10
@export var max_enemigos: int = 50


func obtener_enemigos() -> Array[PackedScene]:
	var lista: Array[PackedScene] = []
	var restante := presupuesto

	
	while lista.size() < max_enemigos:
		# Enemigos que todavía se pueden pagar
		var asequibles: Array[PackedScene] = []
		for escena in costes:
			var coste: int = costes[escena]
			if escena != null and coste > 0 and coste <= restante:
				asequibles.append(escena)

		if asequibles.is_empty():
			break

		var elegido: PackedScene = _elegir_con_peso(asequibles)
		lista.append(elegido)
		restante -= costes[elegido]

	return lista


func _elegir_con_peso(opciones: Array[PackedScene]) -> PackedScene:
	var total := 0.0
	for escena in opciones:
		total += maxf(0.0, pesos.get(escena, 1.0))
	if total <= 0.0:
		return opciones.pick_random()
	var tirada := randf() * total
	for escena in opciones:
		tirada -= maxf(0.0, pesos.get(escena, 1.0))
		if tirada <= 0.0:
			return escena
	return opciones.back()
