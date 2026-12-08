class_name Vida extends Node


signal vidaCambiada(vidaActual: int)
#Cantidad de daño recibido
#puedeMatar = true si viene de un enemigo, false si es de un efecto.
signal dañoRecibido(cantidad: int, puedeMatar: bool)
# Cantidad curada
signal curado(cantidad: int)
signal murio

@export var vidaMaxima: int = 100

var vidaActual: int
var muerto: bool = false


func _ready() -> void:
	vidaActual = vidaMaxima


func recibirDaño(_cantidad: int, _puedeMatar: bool = true) -> void:
	pass


func curar(cantidad: int) -> void:
	if muerto or cantidad <= 0:
		return
	var vidaAnterior := vidaActual
	vidaActual = mini(vidaActual + cantidad, vidaMaxima)
	if vidaActual > vidaAnterior:
		curado.emit(vidaActual - vidaAnterior)
	vidaCambiada.emit(vidaActual)


func morir() -> void:
	if muerto:
		return
	muerto = true
	murio.emit()


func reiniciar() -> void:
	muerto = false
	vidaActual = vidaMaxima
	vidaCambiada.emit(vidaActual)
