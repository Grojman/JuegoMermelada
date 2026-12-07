extends Area2D
class_name Bala

@export var velocidad: float = 800.0
## Segundos antes de borrarse si no toca nada.
@export var tiempo_vida: float = 3.0

# Los asigna ArmaDistancia al disparar
var direccion: Vector2 = Vector2.RIGHT
var lanzador: Node
var contenedor: EffectsContainer


func _ready() -> void:
	body_entered.connect(_on_impacto)
	get_tree().create_timer(tiempo_vida).timeout.connect(queue_free)


func _physics_process(delta: float) -> void:
	print("Bala: Direccion %d, Velocidad: %d", direccion, velocidad)
	global_position += direccion * velocidad * delta


func _on_impacto(body: Node) -> void:

	var yo: Node = self
	if is_instance_valid(lanzador) and (body == lanzador or body.is_ancestor_of(lanzador)):
		return
	if contenedor:
		contenedor.apply_effects(lanzador, self, body)
	queue_free()
