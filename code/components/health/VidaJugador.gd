class_name VidaJugador extends Node

signal vidaCambiada(vidaActual: int)
signal entroEnNegativo
signal salioDeNegativo
signal murio

@export var vidaMaxima: int = 100
@export var tiempoMaximoNegativo: float = 10.0
## Segundos sin recibir golpes de enemigo tras recibir uno.
@export var tiempoInvulnerable: float = 1.0

var vidaActual: int
var tiempoDeVida: float = 0.0 # Lo que queda de cuenta atrás en negativo
var tiempoInvulnerableRestante: float = 0.0

var enNegativo: bool = false
var muerto: bool = false


func _ready() -> void:
	vidaActual = vidaMaxima


func _process(delta: float) -> void:
	if muerto:
		return
	if tiempoInvulnerableRestante > 0.0:
		tiempoInvulnerableRestante -= delta
	if enNegativo:
		tiempoDeVida -= delta
		if tiempoDeVida <= 0.0:
			morir()


func recibirDaño(cantidad: int, puedeMatar: bool = true) -> void:
	if muerto or cantidad <= 0:
		return

	if puedeMatar:
		# Ignorar golpes de enemigo mientras somos invulnerables
		if esInvulnerable():
			return
		vidaActual -= cantidad
		if vidaActual <= 0:
			enNegativo = true
			tiempoDeVida = tiempoMaximoNegativo
			entroEnNegativo.emit()
		tiempoInvulnerableRestante = tiempoInvulnerable
		if enNegativo:
			morir()
			return
	else:
		
		vidaActual -= cantidad
		vidaCambiada.emit(vidaActual)

		if vidaActual < 0 and not enNegativo:
			print("A negativo")
			enNegativo = true
			tiempoDeVida = tiempoMaximoNegativo
			entroEnNegativo.emit()


func curar(cantidad: int) -> void:
	if muerto or cantidad <= 0:
		return

	vidaActual = mini(vidaActual + cantidad, vidaMaxima)
	vidaCambiada.emit(vidaActual)

	if vidaActual >= 0 and enNegativo:
		print("A positivo")
		enNegativo = false
		salioDeNegativo.emit()


func esInvulnerable() -> bool:
	return tiempoInvulnerableRestante > 0.0


func morir() -> void:
	if muerto:
		return
	print("Murio")
	muerto = true
	enNegativo = false
	murio.emit()


func reiniciar() -> void:
	muerto = false
	enNegativo = false
	tiempoDeVida = 0.0
	tiempoInvulnerableRestante = 0.0
	vidaActual = vidaMaxima
	vidaCambiada.emit(vidaActual)
