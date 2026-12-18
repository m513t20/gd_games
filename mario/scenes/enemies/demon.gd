extends CharacterBody2D

const possesion_name = "demon"

@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var projectile_spawn = $ProjectileSpawn
@onready var projectiles = $Projectiles
@onready var projectile_scene = preload("res://scenes/enemies/projectile.tscn")

@export var attack_cooldown: float = 2.0
@export var active: bool = true

var attack_timer: float = attack_cooldown
var is_facing_right = false

func _ready() -> void:
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if active:
		attack_timer -= delta
		if attack_timer <= 0:
			attack()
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
	attack_timer = attack_cooldown
	await sprite.animation_finished
	sprite.play("idle")

func _on_attack_body_entered(body: Node2D) -> void:
	if body is BasePlayer:
		body.damage()
