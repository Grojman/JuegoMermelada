class_name VidaEnemigo extends Vida

@export var myself: Node



func recibirDaño(cantidad: int, puedeMatar: bool = true) -> void:
	if muerto or cantidad <= 0:
		return

	dañoRecibido.emit(cantidad, puedeMatar)
	vidaActual = maxi(vidaActual - cantidad, 0)
	vidaCambiada.emit(vidaActual)

	if vidaActual == 0:
		morir()


func morir() -> void:
	if muerto:
		return
	super()
	if myself:
		myself.queue_free()
