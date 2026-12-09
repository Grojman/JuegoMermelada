class_name SeleccionFija extends SelectionEnemies

@export var enemigos: Dictionary[PackedScene, int] = {}

@export var mezclar: bool = true


func obtener_enemigos() -> Array[PackedScene]:
	var lista: Array[PackedScene] = []
	for escena in enemigos:
		if escena == null:
			continue
		for i in enemigos[escena]:
			lista.append(escena)
	if mezclar:
		lista.shuffle()
	return lista
