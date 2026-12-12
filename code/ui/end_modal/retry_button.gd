extends Button

func _ready() -> void:
	pressed.connect(_reload_scene)

func _reload_scene() -> void:
	GameData.reiniciar()
	get_tree().reload_current_scene()
