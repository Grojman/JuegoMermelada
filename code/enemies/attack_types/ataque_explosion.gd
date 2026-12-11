class_name AtaqueExplosion extends Node


@export var distancia_activacion: float = 120.0

@export var parar_al_avisar: bool = true

@export_group("Aviso")
@export var tiempo_aviso: float = 0.6
@export var parpadeos: int = 3
@export var color_aviso: Color = Color(1, 0.3, 0.3)

@export_group("Daño")

@export var daño: int = 0
@export var radio_daño: float = 150.0

@export_group("Referencias")

@export var myself: Node2D

@export var player: Node2D

@export var vida: VidaEnemigo

var activado: bool = false


func _ready() -> void:
	if myself == null:
		myself = get_parent() as Node2D
	if player == null:
		player = get_tree().get_first_node_in_group("jugador") as Node2D
	if vida == null:
		vida = Components.find_node_by_type(get_parent(), VidaEnemigo) as VidaEnemigo


func _physics_process(_delta: float) -> void:
	if activado or not _hay_jugador():
		return
	if myself.global_position.distance_to(player.global_position) <= distancia_activacion:
		_explotar()


func _hay_jugador() -> bool:
	return is_instance_valid(myself) and is_instance_valid(player)


func _explotar() -> void:
	activado = true

	if parar_al_avisar:
		var movimiento := Components.find_node_by_type(myself, MovementController) as MovementController
		if movimiento:
			movimiento.set_physics_process(false)

	await _avisar()
	# Puede haber muerto mientras avisaba (p. ej. lo has matado tú)
	if not is_instance_valid(myself) or (vida and vida.muerto):
		return

	if daño > 0 and is_instance_valid(player) \
			and myself.global_position.distance_to(player.global_position) <= radio_daño:
		var vida_jugador := Components.find_node_by_type(player, VidaJugador) as VidaJugador
		if vida_jugador:
			vida_jugador.recibirDaño(daño)

	if vida:
		vida.morir()
	else:
		myself.queue_free()


func _avisar() -> void:
	if tiempo_aviso <= 0.0 or parpadeos <= 0:
		return
	var color_original := myself.modulate
	var paso := tiempo_aviso / (parpadeos * 2)
	var tween := create_tween()
	for i in parpadeos:
		tween.tween_property(myself, "modulate", color_aviso, paso)
		tween.tween_property(myself, "modulate", color_original, paso)
	await tween.finished
