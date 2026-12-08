extends MouseSkillComponent
class_name ArmaDistancia

@export var bala: PackedScene
@export var efectos: EffectsGiver
@export var player_effects: EffectsGiver
@export var player: CharacterBody2D
@export var origen: Node2D

@export var life_drained: int = 10

func _ready() -> void:
	super() 
	if origen == null:
		var yo: Node = self
		origen = yo as Node2D if yo is Node2D else get_parent() as Node2D
	if efectos == null:
		efectos = Components.find_node_by_type(get_parent(), EffectsGiver) as EffectsGiver


func action(_delta: float) -> void:
	if bala == null or origen == null:
		push_warning("ArmaDistancia: falta asignar 'bala' u 'origen'")
		return

	var nueva_bala: Node2D = bala.instantiate()

	# Los efectos viajan en un EffectsContainer nuevo para cada bala
	var contenedor := EffectsContainer.new()
	if efectos:
		efectos.prepare_container(contenedor)
	if player_effects:
		player_effects.prepare_container(contenedor)

	var direccion := (origen.get_global_mouse_position() - origen.global_position).normalized()

	get_tree().current_scene.add_child(nueva_bala)
	nueva_bala.global_position = origen.global_position
	nueva_bala.rotation = direccion.angle()

	var b := nueva_bala as Bala
	if b:
		b.direccion = direccion
		b.lanzador = origen
		b.contenedor = contenedor

	if(player != null):
		print("ArmaDistancia: aplicando daño de %d" % life_drained)
		var vida = Components.find_node_by_type(player, VidaJugador) as VidaJugador
		if vida != null:
			vida.recibirDaño(life_drained, false)
