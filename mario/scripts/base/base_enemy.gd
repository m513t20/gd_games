extends BaseActor
class_name BaseEnemy

@onready var collision: CollisionShape2D = $CollisionShape2D

@export var attack_cooldown: float = 2.0
var attack_timer: float

func attack():
	pass

func process_attack(delta: float):
	attack_timer -= delta
	if attack_timer <= 0:
		attack()
		attack_timer = attack_cooldown
