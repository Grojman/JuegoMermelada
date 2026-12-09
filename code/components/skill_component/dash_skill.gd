extends SkillComponent
class_name DashComponent

var dash_speed: float = 2000
var dash_duration: float = 0.2
var dashing: bool = false
var dash_timer: Timer
@export var player: Node
var mov: MovementController


func _ready() -> void:
	super._ready()
	mov = Components.find_node_by_type(player, MovementController) as MovementController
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
	print(mov.speed)
		

func on_dash_ended() -> void:
	print('dash ended')
	mov.speed -= dash_speed
	dashing = false
	print(mov.speed)
