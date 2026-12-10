extends MouseSkillComponent
class_name MeleeWeapon

@export var player: Node
@export var player_giver: EffectsGiver
@export var self_giver: EffectsGiver
@export var weapon_area: Area2D
var animation_timer: Timer
var animation_duration: float = 0.05

@export var normal_attack: CollisionShape2D
@export var cool_attack: CollisionShape2D

func _ready() -> void:
	super._ready()
	animation_timer = Timer.new()
	animation_timer.wait_time = animation_duration
	animation_timer.timeout.connect(_melee_attack)
	animation_timer.one_shot = true
	var vida = Components.find_node_by_type(player, Vida) as Vida
	vida.vidaCambiada.connect(damage_taken)
	add_child(animation_timer)
	damage_taken(vida.vidaActual)

func damage_taken(vida: float):
	normal_attack.set_deferred("disabled", vida < 0)
	cool_attack.set_deferred("disabled", vida >= 0)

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
