class_name VidaJugador extends Vida


signal entroEnNegativo
signal salioDeNegativo
signal perdioVidaMaxima(cuanto: float)

@export var tiempoMaximoNegativo: float = 10.0
## Segundos sin recibir golpes de enemigo tras recibir uno.
@export var tiempoInvulnerable: float = 1.0

var tiempoDeVida: float = 0.0 # Lo que queda de cuenta atrás en negativo
var tiempoInvulnerableRestante: float = 0.0
var enNegativo: bool = false
var invulnerable_forzado: bool = false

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
		tiempoInvulnerableRestante = tiempoInvulnerable
		dañoRecibido.emit(cantidad, true)
		vidaActual -= cantidad
		vidaCambiada.emit(vidaActual)
		# Un enemigo no te deja en negativo: te mata
		if vidaActual <= 0:
			morir()
		return

	dañoRecibido.emit(cantidad, false)
	vidaActual -= cantidad
	vidaCambiada.emit(vidaActual)

	if vidaActual < 0 and not enNegativo:
		enNegativo = true
		tiempoDeVida = tiempoMaximoNegativo
		entroEnNegativo.emit()

func reset() -> void:
	vidaActual = vidaMaxima
	enNegativo = false
	salioDeNegativo.emit()
	muerto = false
	vidaCambiada.emit(vidaActual)
	reiniciar()
	
func quitar_vida_maxima(cantidad: float) -> void:
	vidaMaxima -= cantidad
	perdioVidaMaxima.emit(cantidad)

func curar(cantidad: int) -> void:
	super(cantidad)
	if not muerto and vidaActual >= 0 and enNegativo:
		enNegativo = false
		salioDeNegativo.emit()


func esInvulnerable() -> bool:
	return tiempoInvulnerableRestante > 0.0 or invulnerable_forzado

func forzar_invulnerable() -> void:
	invulnerable_forzado = true

func desactivar_invulnerable_forzado() -> void:
	invulnerable_forzado = false

func morir() -> void:
	enNegativo = false
	super()


func reiniciar() -> void:
	enNegativo = false
	tiempoDeVida = 0.0
	tiempoInvulnerableRestante = 0.0
	super()
