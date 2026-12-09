class_name MovimientoEnemigo extends MovementController


@export var player: Node2D

@export_group("Separación")
## Distancia a la que empieza a apartarse de otros enemigos (0 = desactivado).
## Que sea algo mayor que el tamaño del enemigo para que no lleguen a solaparse.
@export var radio_separacion: float = 180.0
## Cuánto pesa apartarse frente a moverse hacia su objetivo.
@export var fuerza_separacion: float = 2.5

const GRUPO_ENEMIGOS := "enemigos"


func _ready() -> void:
	super()
	if player == null:
		player = get_tree().get_first_node_in_group("jugador") as Node2D
	if myself:
		myself.add_to_group(GRUPO_ENEMIGOS)


## Dirección para apartarse de los enemigos cercanos (más fuerte cuanto más cerca).
## Las hijas la suman a su dirección en calculate_direction().
func separacion() -> Vector2:
	if radio_separacion <= 0.0 or not is_instance_valid(myself):
		return Vector2.ZERO
	var empuje := Vector2.ZERO
	for otro in get_tree().get_nodes_in_group(GRUPO_ENEMIGOS):
		if otro == myself or not otro is Node2D:
			continue
		var diferencia: Vector2 = myself.global_position - (otro as Node2D).global_position
		var distancia := diferencia.length()
		if distancia > 0.0 and distancia < radio_separacion:
			# 1 cuando están encima, 0 en el borde del radio
			empuje += diferencia / distancia * (1.0 - distancia / radio_separacion)
	return empuje * fuerza_separacion


func hay_jugador() -> bool:
	return is_instance_valid(player) and is_instance_valid(myself)


func direccion_al_jugador() -> Vector2:
	if not hay_jugador():
		return Vector2.ZERO
	return myself.global_position.direction_to(player.global_position)

func distancia_al_jugador() -> float:
	if not hay_jugador():
		return INF
	return myself.global_position.distance_to(player.global_position)
