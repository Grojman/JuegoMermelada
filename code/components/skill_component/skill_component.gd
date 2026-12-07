class_name SkillComponent
extends CooldownEffect

var button: Key


func _physics_process(delta: float) -> void:
	if Input.is_key_pressed(button):
		try_action(delta)
