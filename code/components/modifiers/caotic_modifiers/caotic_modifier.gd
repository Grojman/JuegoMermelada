extends Modifier
class_name ChaoticModifier

var ALL_MODIFIERS: Array[Array] = [
	[AddAttackSpeedArmaDistancia.new(), 0.08],	# -0.08 s cooldown (base 0.4 s)
	[AddAttackSpeedMelee.new(), 0.08],	# -0.08 s cooldown (base 0.4 s)
	[IncreaseDistanciaArma.new(), 25],	# +25 ranged damage
	[AddDamageToMeleeWeapon.new(), 15],	# +15 melee damage
	[AddDashCooldown.new(), 0.2],	# -0.2 s dash cooldown (base 2 s)
	[AddHealMelee.new(), 10],	# +10 melee healing
	[IncreaseSpeed.new(), 30],	# +30 move speed (base 400)
]
var chosen_modifiers: Array[Modifier] = []

var min: int = 10
var max: int = 30

# Called when the node enters the scene tree for the first time.
func _init() -> void:
	titulo = "Chaotic machinery"
	descripcion = "Arise from the ashes of the sacrifice\n"
	coste_vida = floori(((max - min) * randf())) + min
	var option1 = randi_range(0, ALL_MODIFIERS.size() -1)
	var option2 = randi_range(0, ALL_MODIFIERS.size() -1)
	while option2 == option1:
		option2 = randi_range(0, ALL_MODIFIERS.size() -1)
	var modifier1: Modifier = ALL_MODIFIERS[option1][0] as Modifier
	var modifier2: Modifier = ALL_MODIFIERS[option2][0] as Modifier
	
	modifier1.change_value(ALL_MODIFIERS[option1][1])
	modifier2.change_value(ALL_MODIFIERS[option2][1])
	chosen_modifiers.append(modifier1)
	chosen_modifiers.append(modifier2)

func modify(player: Node, spawner: EnemySpawner) -> void:
	for i in chosen_modifiers:
		i.modify(player, spawner)
