extends Area2D
class_name Bala

@export var velocidad: float = 800.0
## Segundos antes de borrarse si no toca nada.
@export var tiempo_vida: float = 3.0

# Los asigna ArmaDistancia al disparar
var direccion: Vector2 = Vector2.RIGHT
var lanzador: Node
var contenedor: EffectsContainer

var rebotes: int = 0
var _rebotar_ahora: bool = false
var _atravesar_ahora: bool = false

func _ready() -> void:
	body_entered.connect(_on_impacto)
	get_tree().create_timer(tiempo_vida).timeout.connect(queue_free)


func _physics_process(delta: float) -> void:
	global_position += direccion * velocidad * delta


func _on_impacto(body: Node) -> void:

	if is_instance_valid(lanzador) and (body == lanzador or body.is_ancestor_of(lanzador)):
		return
	if contenedor and is_instance_valid(lanzador):
		contenedor.apply_effects(lanzador, self, body)
	if _rebotar_ahora:
		_rebotar_ahora = false
		_aplicar_rebote(body)
		return
	if _atravesar_ahora:
		_atravesar_ahora = false
		return
	queue_free()


func atravesar() -> void:
	_atravesar_ahora = true


func rebotar(maximo: int) -> void:
	if rebotes >= maximo:
		return
	rebotes += 1
	_rebotar_ahora = true


func _aplicar_rebote(body: Node) -> void:
	var desde := global_position - direccion * 24.0
	var hasta := global_position + direccion * 24.0
	var mascara := collision_mask
	if body is TileMapLayer and (body as TileMapLayer).tile_set:
		mascara = (body as TileMapLayer).tile_set.get_physics_layer_collision_layer(0)
	var consulta := PhysicsRayQueryParameters2D.create(desde, hasta, mascara)
	consulta.collide_with_areas = false
	var choque := get_world_2d().direct_space_state.intersect_ray(consulta)
	var normal: Vector2 = choque.normal if choque else -direccion
	direccion = direccion.bounce(normal).normalized()
	rotation = direccion.angle()
	global_position = (choque.position if choque else global_position) + normal * 4.0
