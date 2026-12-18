extends BasePlayer

@onready var collision = $CollisionShape2D
@onready var animation_player = $AnimationPlayer
@onready var attack_shape = $Flippable/Attack/CollisionShape2D

var is_attacking: bool = false
var is_running: bool = false
var collision_abs_position_x: int
var running_speed: int

func _ready() -> void:
	action_desc = "attack"
	special_desc = "run"

	jump_velocity = -700
	running_speed = speed * 2
	max_health = 2
	current_health = max_health
	collision_abs_position_x = abs(collision.position.x)
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if is_attacking:
		if not is_on_floor():
			velocity += get_gravity() * delta * gravity_scale
			move_and_slide()
	elif is_running:
		if not is_on_floor():
			velocity += get_gravity() * delta * gravity_scale
		
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = jump_velocity

		var direction := Input.get_axis("left", "right")
		if direction != 0:
			facing_right = direction > 0
			flip()

		velocity.x = running_speed if facing_right else -running_speed
		if velocity.y < 0:
			sprite.play("jump")
		elif velocity.y > 0:
			sprite.play("fall")
		else:
			sprite.play("run")
		move_and_slide()

	else:
		base_process(delta)


func flip():
	to_flip.scale.x = 1 if facing_right else -1
	collision.position.x = -collision_abs_position_x if facing_right else collision_abs_position_x

func action(event: InputEvent):
	if not event.is_action_pressed("special_1"):
		return
	is_attacking = true
	sprite.play("atack")
	attack_shape.disabled = false
	await sprite.animation_finished
	attack_shape.disabled = true
	sprite.play("idle")
	is_attacking = false

func special(event: InputEvent):
	if event.is_action_pressed("special_2"):
		is_running = true
	elif event.is_action_released("special_2"):
		is_running = false

func die() -> void:
	collision.disabled = true
	set_physics_process(false)
	sprite.stop()
	animation_player.active = true
	animation_player.play("death")
	await animation_player.animation_finished
	unpossesed.emit()

func _on_attack_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and body.has_method("die"):
		body.die()
	elif body is StaticBody2D and body.has_method("destroy"):
		body.destroy()

func _on_attack_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if area.has_method("parry"):
		area.parry()
