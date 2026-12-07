class_name EffectsGiver
extends Node

@export var defaultEffects: Array[Effect] = []

var efects: Array[Effect] = []

func add_effect(e: Effect) -> void:
	efects.append(e)

func _ready() -> void:
	efects.append_array(defaultEffects)
	
func prepare_container(container: EffectsContainer) -> void:
	container.add_many(efects)

func find_effect(effect_type: Variant) -> Effect:
	for effect in efects:
		if is_instance_of(effect, effect_type):
			return effect

	return null
