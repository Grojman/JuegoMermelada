class_name MovimientoDistancia extends MovimientoEnemigo

## Se mantiene a cierta distancia del jugador:
## - Más lejos que distancia_max: se acerca.
## - Más cerca que distancia_min: tras un pequeño retraso, se aleja (más lento que el jugador).
## - Entre las dos: se queda quieto o rodea al jugador.
## Además se aparta de otros enemigos para no amontonarse.

@export var distancia_min: float = 250.0
@export var distancia_max: float = 400.0
## Si está activo, cuando está a buena distancia rodea al jugador en vez de quedarse quieto.
@export var moverse_de_lado: bool = true
## Velocidad al moverse de lado, en proporción a speed (0.5 = la mitad).
@export_range(0.0, 1.0) var velocidad_lateral: float = 0.5

@export_group("Huida")
## Segundos que el jugador tiene que estar cerca antes de que empiece a alejarse.
@export var retraso_huida: float = 0.6
## Velocidad al alejarse, en proporción a speed. Por debajo de 1 el jugador puede alcanzarle.
@export_range(0.0, 1.0) var velocidad_huida: float = 0.5

var sentido_lateral: float = 1.0 # 1 o -1: hacia qué lado rodea
var tiempo_cerca: float = 0.0 # Cuánto lleva el jugador dentro de distancia_min


func _ready() -> void:
	super()
	# Cada enemigo rodea hacia un lado distinto al azar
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
		# Se queda quieto un momento (el jugador puede golpearle) y luego huye despacio
		if tiempo_cerca < retraso_huida:
			return Vector2.ZERO
		return -hacia_jugador * velocidad_huida
	if moverse_de_lado:
		# Perpendicular a la dirección al jugador: lo rodea
		return hacia_jugador.orthogonal() * sentido_lateral * velocidad_lateral
	return Vector2.ZERO
