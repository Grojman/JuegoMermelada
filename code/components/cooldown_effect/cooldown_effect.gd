extends Node2D
class_name CooldownEffect

@export var cooldown: float = 1
var enabled: bool = true
var blocked: bool = false
var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	timer.one_shot = true
	timer.timeout.connect(_end)
	add_child(timer)

func try_action(delta: float) -> void:
	if enabled and not blocked:
		action(delta)
		blocked = true
		timer.wait_time = cooldown
		timer.start()

func action(delta: float) -> void:
	pass
	
func _end() -> void:
	blocked = false
