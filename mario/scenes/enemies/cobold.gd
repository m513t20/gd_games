extends CharacterBody2D

const possesion_name = "cobold"

@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var sprite: AnimatedSprite2D = $Flippable/AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var attack_shape = $Flippable/Attack/CollisionShape2D
@onready var to_flip: Node2D = $Flippable

@export var attack_cooldown: float = 2.0
@export var patrolling: bool = false

var facing_right: bool = true
var collision_abs_position_x: int
var attack_timer: float = attack_cooldown
var is_attacking = false
var patrol_origin_x: float
var patrol_dir: int = 1
var is_initialized: bool = false

func _ready() -> void:
	collision_abs_position_x = abs(collision.position.x)
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	attack_timer -= delta
	if attack_timer <= 0:
		attack()
		attack_timer = attack_cooldown
	move()
	move_and_slide()

func move(patrol_distance: float = 96.0, move_speed: float = 60.0) -> void:
	if is_attacking or not patrolling:
		velocity.x = 0
		return
	
	if not is_initialized:
		patrol_origin_x = position.x
		patrol_dir = 1
		is_initialized = true
	
	if patrol_dir > 0 and position.x >= patrol_origin_x + patrol_distance:
		patrol_dir = -1
	elif patrol_dir < 0 and position.x <= patrol_origin_x - patrol_distance:
		patrol_dir = 1
	
	velocity.x = patrol_dir * move_speed
	
	var new_facing: bool = patrol_dir < 0
	if new_facing != facing_right:
		facing_right = new_facing
		to_flip.scale.x = 1 if facing_right else -1
		collision.position.x = -collision_abs_position_x if facing_right else collision_abs_position_x
	
	if sprite.sprite_frames and sprite.sprite_frames.has_animation("run"):
		sprite.play("run")
	elif sprite.sprite_frames and sprite.sprite_frames.has_animation("walk"):
		sprite.play("walk")

func die() -> void:
	collision.disabled = true
	set_physics_process(false)
	sprite.stop()
	animation_player.active = true
	animation_player.play("death")
	await animation_player.animation_finished
	queue_free()

func attack():
	if is_attacking:
		return
	sprite.play("atack")
	is_attacking = true
	attack_shape.disabled = false
	await sprite.animation_finished
	attack_shape.disabled = true
	sprite.play("idle")
	is_attacking = false

func _on_attack_body_entered(body: Node2D) -> void:
	if body is BasePlayer:
		body.damage()
