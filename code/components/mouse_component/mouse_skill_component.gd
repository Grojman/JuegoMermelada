extends CooldownEffect
class_name MouseSkillComponent

@export var mouse_button: MouseButton

func _physics_process(delta: float) -> void:
	if Input.is_mouse_button_pressed(mouse_button):
		try_action(delta)
