class_name Modifier
extends Node

var coste_vida: float = 0
var titulo: String = ""
var descripcion: String = ""
var appear_once: bool = false
var ruta_imagen: String = ""

func modify(player: Node, spawner: EnemySpawner) -> void:
	pass

func change_value(new_value: float) -> void:
	pass
