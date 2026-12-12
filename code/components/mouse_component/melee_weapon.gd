extends MouseSkillComponent
class_name MeleeWeapon

@export var player: Node
@export var player_giver: EffectsGiver
@export var self_giver: EffectsGiver
@export var weapon_area: Area2D
var animation_timer: Timer
var animation_duration: float = 1
@export var sprite: AnimatedSprite2D
@export var normal_attack: CollisionShape2D
@export var cool_attack: CollisionShape2D
var vida: Vida
var scale_value: float

func add_animation_duration(value: float) -> void:
	animation_duration += value
	sprite.sprite_frames.set_animation_speed("default", animation_duration)
	sprite.sprite_frames.set_animation_speed("buffed", animation_duration)

func _ready() -> void:
	super._ready()
	animation_timer = Timer.new()
	animation_timer.wait_time = animation_duration
	animation_timer.timeout.connect(hide_weapon)
	animation_timer.one_shot = true
	vida = Components.find_node_by_type(player, Vida) as Vida
	vida.vidaCambiada.connect(damage_taken)
	add_child(animation_timer)
	damage_taken(vida.vidaActual)
	sprite.visible = false
	scale_value = scale.x
	

func damage_taken(vida_: float):
	if scale_value == 0 or prevent_once:
		prevent_once = false
		return
	_check_life()
	normal_attack.set_deferred("disabled", vida_ < 0)
	cool_attack.set_deferred("disabled", vida_ >= 0)

var prevent_once: bool = false

func _check_life() -> void:
	if not vida.vidaActual > 0:
		if scale.x == scale_value:
			scale *= 2
	else:
		if scale.x != scale_value:
			scale = Vector2(scale_value, scale_value)

func action(delta: float) -> void:
	Sonidos.reproducir(Sonidos.ATAQUE_MELEE)
	prevent_once = vida.vidaActual < 0
	if not prevent_once:
		_check_life()
	sprite.stop()
	sprite.visible = true
	sprite.play("default" if vida.vidaActual > 0 else "buffed")
	animation_timer.start()
	_melee_attack()

func hide_weapon():
	sprite.visible = false
	
func _melee_attack() -> void:
	var bodies = weapon_area.get_overlapping_bodies()
	var ataque: EffectsContainer = EffectsContainer.new()
	player_giver.prepare_container(ataque)
	self_giver.prepare_container(ataque)
	for b in bodies:
		ataque.apply_effects(player, null, b)
	var parry := self_giver.find_effect(ParryBullet)
	if parry:
		for a in weapon_area.get_overlapping_areas():
			if a is Bala:
				parry.Apply(player, null, a)
