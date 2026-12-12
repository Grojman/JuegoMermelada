extends SkillComponent
class_name DashComponent

@export var dash_speed: float = 2000
@export var dash_duration: float = 0.2
var dashing: bool = false
var dash_timer: Timer
@export var player: Node
var mov: MovementController
var health: VidaJugador

func _ready() -> void:
	super._ready()
	mov = Components.find_node_by_type(player, MovementController) as MovementController
	health = Components.find_node_by_type(player, VidaJugador) as VidaJugador
	button = KEY_SHIFT
	cooldown = 2
	dash_timer = Timer.new()
	dash_timer.wait_time = dash_duration
	dash_timer.one_shot = true
	dash_timer.timeout.connect(on_dash_ended)
	add_child(dash_timer)

func action(delta: float) -> void:
	dash_timer.start()
	dashing = true
	mov.speed += dash_speed
	health.forzar_invulnerable()

func on_dash_ended() -> void:
	mov.speed -= dash_speed
	dashing = false
	health.desactivar_invulnerable_forzado()
