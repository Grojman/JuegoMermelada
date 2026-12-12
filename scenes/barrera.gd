extends StaticBody2D

@export var spawner: EnemySpawner

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawner.oleada_terminada.connect(a)

func a(a_):
	queue_free()
