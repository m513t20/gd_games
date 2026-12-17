extends CharacterBody2D

@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var attack_shape: CollisionShape2D = $Attack/CollisionShape2D

@export var attack_cooldown: float = 2.0
var attack_timer: float = attack_cooldown

func _ready() -> void:
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	attack_timer -= delta
	if attack_timer <= 0:
		attack()
		attack_timer = attack_cooldown
	move_and_slide()


func die() -> void:
	collision.disabled = true
	set_physics_process(false)
	sprite.stop()
	animation_player.active = true
	animation_player.play("death")
	await animation_player.animation_finished
	queue_free()

func attack():
	sprite.play("atack")
	attack_shape.disabled = false
	await sprite.animation_finished
	attack_shape.disabled = true
	sprite.play("idle")

func _on_attack_body_entered(body: Node2D) -> void:
	if body is BasePlayer:
		body.damage()
