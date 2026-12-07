class_name VidaEnemigo extends Node


signal vidaCambiada(vidaActual: int)
signal murio

@export var vidaMaxima: int = 30
@export var myself: Node

var vidaActual: int
var muerto: bool = false


func _ready() -> void:
	vidaActual = vidaMaxima


func recibirDaño(cantidad: int, _puedeMatar: bool = true) -> void:
	if muerto or cantidad <= 0:
		return

	vidaActual = maxi(vidaActual - cantidad, 0)
	vidaCambiada.emit(vidaActual)

	if vidaActual == 0:
		morir()


func morir() -> void:
	if muerto:
		return
	muerto = true
	murio.emit()
	if myself:
		myself.queue_free()
