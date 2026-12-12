class_name AtaqueDistancia extends CooldownEffect

## Dispara balas al jugador cuando está a menos de 'alcance'.
## El cooldown entre disparos es el 'cooldown' de CooldownEffect.

## Escena de la bala (p. ej. bala_enemiga.tscn).
@export var bala: PackedScene
## Efectos que lleva la bala (p. ej. un EffectsGiver con DamagePlayer).
## Si se deja vacío, se busca un EffectsGiver en el enemigo.
@export var efectos: EffectsGiver
## Distancia máxima a la que dispara. Que sea al menos la distancia_max del movimiento.
@export var alcance: float = 500.0
## Enemigo que dispara. Si se deja vacío, se usa el padre.
@export var myself: Node2D
## Si se deja vacío, se busca el nodo del grupo "jugador".
@export var player: Node2D

@export_group("Abanico")
@export var balas_por_disparo: int = 1
@export var dispersion_grados: float = 40.0

@export_group("Aviso")
## Segundos que el enemigo brilla antes de disparar, para que el jugador pueda esquivar (0 = sin aviso).
@export var tiempo_aviso: float = 0.3
@export var color_aviso: Color = Color(2, 2, 2)


func _ready() -> void:
	super() # Crea el timer del cooldown
	if myself == null:
		myself = get_parent() as Node2D
	if player == null:
		player = get_tree().get_first_node_in_group("jugador") as Node2D
	if efectos == null:
		efectos = Components.find_node_by_type(get_parent(), EffectsGiver) as EffectsGiver


func _physics_process(delta: float) -> void:
	if not _puede_disparar():
		return
	if myself.global_position.distance_to(player.global_position) <= alcance:
		try_action(delta)


func action(_delta: float) -> void:
	if bala == null:
		push_warning("AtaqueDistancia: falta asignar 'bala'")
		return

	if tiempo_aviso > 0.0:
		await _avisar()
		# Puede haber muerto el enemigo o el jugador mientras avisaba
		if not _puede_disparar():
			return

	_disparar()


func _puede_disparar() -> bool:
	return is_instance_valid(myself) and is_instance_valid(player)


func _avisar() -> void:
	var color_original := myself.modulate
	var tween := create_tween()
	tween.tween_property(myself, "modulate", color_aviso, tiempo_aviso * 0.5)
	tween.tween_property(myself, "modulate", color_original, tiempo_aviso * 0.5)
	await tween.finished


func _disparar() -> void:
	var direccion_base := myself.global_position.direction_to(player.global_position)
	var cantidad := maxi(1, balas_por_disparo)
	for i in cantidad:
		var desvio := 0.0
		if cantidad > 1:
			desvio = deg_to_rad(lerpf(-dispersion_grados * 0.5, dispersion_grados * 0.5, float(i) / (cantidad - 1)))
		_crear_bala(direccion_base.rotated(desvio))


func _crear_bala(direccion: Vector2) -> void:
	var nueva_bala: Node2D = bala.instantiate()

	var contenedor := EffectsContainer.new()
	if efectos:
		efectos.prepare_container(contenedor)

	# A la escena, no al enemigo, para que no se mueva con él ni muera con él
	get_tree().current_scene.add_child(nueva_bala)
	nueva_bala.global_position = myself.global_position
	nueva_bala.rotation = direccion.angle()

	var b := nueva_bala as Bala
	if b:
		b.direccion = direccion
		b.lanzador = myself
		b.contenedor = contenedor
