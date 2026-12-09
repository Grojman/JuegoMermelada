extends Area2D
@export var player: Node

func to_shop() -> void:
    GameData.save_player(player)
    get_tree().change_scene_to_file("res://scenes/test.tscn")
		
func _ready() -> void:
    body_entered.connect(_on_body_entered)



func _on_body_entered(body: Node2D) -> void:
    if body.is_in_group("jugador"):
        player = body
        to_shop.call_deferred()