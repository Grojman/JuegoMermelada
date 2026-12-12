class_name MovimientoDistancia extends MovimientoEnemigo


@export var distancia_min: float = 250.0
@export var distancia_max: float = 400.0
@export var moverse_de_lado: bool = true
@export_range(0.0, 1.0) var velocidad_lateral: float = 0.5

@export_group("Huida")
@export var retraso_huida: float = 0.6
@export_range(0.0, 1.0) var velocidad_huida: float = 0.5

var sentido_lateral: float = 1.0
var tiempo_cerca: float = 0.0


func _ready() -> void:
	super()
	sentido_lateral = 1.0 if randf() < 0.5 else -1.0


func _physics_process(delta: float) -> void:
	if distancia_al_jugador() < distancia_min:
		tiempo_cerca += delta
	else:
		tiempo_cerca = 0.0
	super(delta)


func calculate_direction() -> Vector2:
	if not hay_jugador():
		return Vector2.ZERO
	return (_direccion_objetivo() + separacion()).limit_length(1.0)


func _direccion_objetivo() -> Vector2:
	var distancia := distancia_al_jugador()
	var hacia_jugador := direccion_al_jugador()

	if distancia > distancia_max:
		return hacia_jugador
	if distancia < distancia_min:
		if tiempo_cerca < retraso_huida:
			return Vector2.ZERO
		return -hacia_jugador * velocidad_huida
	if moverse_de_lado:
		return hacia_jugador.orthogonal() * sentido_lateral * velocidad_lateral
	return Vector2.ZERO
