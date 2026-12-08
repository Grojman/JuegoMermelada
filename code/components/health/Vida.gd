class_name Vida extends Node


signal vidaCambiada(vidaActual: int)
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
	vidaActual = mini(vidaActual + cantidad, vidaMaxima)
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
