extends MouseSkillComponent
class_name MeleeWeapon

@export var player: Node
@export var player_giver: EffectsGiver
@export var self_giver: EffectsGiver
@export var weapon_area: Area2D
var animation_timer: Timer
var animation_duration: float = 0.05

func _ready() -> void:
	super._ready()
	animation_timer = Timer.new()
	animation_timer.wait_time = animation_duration
	animation_timer.timeout.connect(_melee_attack)
	animation_timer.one_shot = true
	add_child(animation_timer)

func action(delta: float) -> void:
	print('APLICAR ANIMACION')
	animation_timer.start()

func _melee_attack() -> void:
	print('ATAQUE')
	var bodies = weapon_area.get_overlapping_bodies()
	var ataque: EffectsContainer = EffectsContainer.new()
	player_giver.prepare_container(ataque)
	self_giver.prepare_container(ataque)
	for b in bodies:
		ataque.apply_effects(player, null, b)
