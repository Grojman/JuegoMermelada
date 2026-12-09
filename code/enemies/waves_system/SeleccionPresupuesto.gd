class_name SeleccionPresupuesto extends SelectionEnemies

@export var costes: Dictionary[PackedScene, int] = {}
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

		var elegido: PackedScene = asequibles.pick_random()
		lista.append(elegido)
		restante -= costes[elegido]

	return lista
