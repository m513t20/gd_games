extends BasePlayer

@onready var collision = $CollisionShape2D
@onready var projectile_spawn = $Flippable/ProjectileSpawn
@onready var projectiles = $Projectiles
@onready var projectile_scene = preload("res://scenes/enemies/projectile.tscn")

var is_attacking: bool = false
var is_flying: bool = false
var collision_abs_position_x: int

func _ready() -> void:
	action_desc = "shoot"
	special_desc = "fly (hold)"
	
	speed = 180
	jump_velocity = 0
	collision_abs_position_x = abs(collision.position.x)
	max_health = 2
	current_health = max_health
	sprite.play("idle")
	print(to_flip.scale)

func _physics_process(delta: float) -> void:
	if is_attacking:
		move_and_slide()
	elif is_flying:
		var direction := Input.get_axis("left", "right")
		var vertical_direction := Input.get_axis("up", "down")
		if direction:
			sprite.play("walk")
			facing_right = direction > 0
			flip()
			velocity.x = direction * speed
		else:
			sprite.play("idle")
			velocity.x = move_toward(velocity.x, 0, speed)
			
		if vertical_direction:
			velocity.y = vertical_direction * speed
		else:
			velocity.y = move_toward(velocity.y, 0, speed)
		move_and_slide()
	else:
		base_process(delta)

func flip():
	to_flip.scale.x = -1 if facing_right else 1
	collision.position.x = collision_abs_position_x if facing_right else -collision_abs_position_x

func action(event: InputEvent):
	if not event.is_action_pressed("special_1"):
		return
	sprite.play("atack")
	var projectile = projectile_scene.instantiate()
	projectile.facing_right = facing_right
	projectile.is_paried = true
	projectiles.add_child(projectile)
	projectile.global_position = projectile_spawn.global_position
	await sprite.animation_finished
	sprite.play("idle")

func special(event: InputEvent):
	if event.is_action_pressed("special_2"):
		is_flying = true
	elif event.is_action_released("special_2"):
		is_flying = false

func die() -> void:
	set_physics_process(false)
	sprite.stop()
	sprite.play("death")
	await sprite.animation_finished
	unpossesed.emit()
