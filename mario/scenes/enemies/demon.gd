extends BaseEnemy

const possesion_name = "demon"

@onready var projectile_spawn = $ProjectileSpawn
@onready var projectiles = $Projectiles
@onready var projectile_scene = preload("res://scenes/enemies/projectile.tscn")

@export var active: bool = true

func _ready() -> void:
	attack_timer = attack_cooldown
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if active:
		process_attack(delta)
	move_and_slide()

func die() -> void:
	collision.disabled = true
	set_physics_process(false)
	sprite.stop()
	sprite.play("death")
	await sprite.animation_finished
	queue_free()

func attack():
	sprite.play("atack")
	var projectile = projectile_scene.instantiate()
	projectile.position = projectile_spawn.position 
	projectile.facing_right = false
	projectiles.add_child(projectile)
	await sprite.animation_finished
	sprite.play("idle")

func _on_attack_body_entered(body: Node2D) -> void:
	if body is BasePlayer:
		body.damage()
