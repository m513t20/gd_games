extends CharacterBody2D
class_name BasePlayer

signal possesed
signal unpossesed
signal health_updated

var max_health = 3
var current_health
var speed = 300.0
var jump_velocity = -400.0
var facing_right: bool = true
var action_desc: String
var special_desc: String
@export var gravity_scale: float = 1.0
@export var sprite: AnimatedSprite2D
@export var to_flip: Node2D

func _input(event: InputEvent) -> void:
	if event.is_action("special_1"):
		action(event)
	elif event.is_action("special_2"):
		special(event)
	elif event.is_action_pressed("unposses"):
		unpossesed.emit()
		
		
func base_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity_scale

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		sprite.play("walk")
		facing_right = direction > 0
		flip()
		velocity.x = direction * speed
	else:
		sprite.play("idle")
		velocity.x = move_toward(velocity.x, 0, speed)

	if velocity.y < 0:
		sprite.play("jump")
	elif velocity.y > 0:
		sprite.play("fall")

	move_and_slide()

func damage():
	current_health -= 1
	request_health_update()
	if current_health <= 0:
		die()

func request_health_update():
	health_updated.emit(max_health, current_health)

func die():
	pass

func flip():
	pass

func action(event: InputEvent):
	pass

func special(event: InputEvent):
	pass
