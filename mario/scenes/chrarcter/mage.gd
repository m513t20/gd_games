extends BasePlayer

signal respawn

@onready var damage_area = $Flipable/ChargeDamageArea/CollisionShape2D
@onready var possesion_area = $Flipable/InteractPossesionArea/CollisionShape2D

@export var dash_time: float = 0.3
@export var use_time: float = 1.2
@export var dash_velocity: Vector2

var dash_timer: float = 0.0
var use_timer: float = 0.0
var can_dash: bool = true


func _ready() -> void:
	action_desc = "dash"
	special_desc = "posses enemy"
	
	gravity_scale -= 0.3
	jump_velocity = -600
	current_health = max_health
	sprite.play("idle")

func _physics_process(delta: float) -> void:
	if dash_timer > 0:
		dash_timer -= delta
		velocity = dash_velocity if facing_right else -dash_velocity
		move_and_slide()
		if dash_timer <= 0:
			damage_area.disabled = true
			set_collision_mask_value(2, true)
			sprite.play("idle")
	elif use_timer > 0:
		use_timer -= delta
		if use_timer <= 0:
			possesion_area.disabled = true
			sprite.play("idle")
	else: 
		base_process(delta)
		can_dash = can_dash if can_dash else  is_on_floor()

func flip():
	to_flip.scale.x = 1 if facing_right else -1

func action(event: InputEvent):
	if not can_dash or not event.is_action_pressed("special_1"):
		return
	set_collision_mask_value(2, false)
	sprite.play("dash")
	dash_timer = dash_time
	damage_area.disabled = false
	can_dash = false

func special(event: InputEvent):
	if  not event.is_action_pressed("special_2"):
		return
	sprite.play("interact")
	use_timer = use_time
	possesion_area.disabled = false

func die() -> void:
	set_physics_process(false)
	sprite.stop()
	sprite.play("death")
	await sprite.animation_finished
	respawn.emit()
	queue_free()

func _on_charge_damage_area_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and body.has_method("die"):
		body.die()
		dash_timer += dash_time / 2
	elif body is StaticBody2D and body.has_method("destroy"):
		body.destroy()

func _on_interact_possesion_area_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		sprite.play()
		possesed.emit(body)
