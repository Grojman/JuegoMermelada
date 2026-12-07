class_name EffectsContainer
extends Node

var effects: Array[Effect] = []

func add_many(e: Array[Effect]) -> void:
	effects.append_array(e)

func add_effect(e: Effect) -> void:
	effects.append(e)

func apply_effects(sender: Node, carry: Node, reciever: Node):
	for e in effects:
		e.Apply(sender, carry, reciever)
