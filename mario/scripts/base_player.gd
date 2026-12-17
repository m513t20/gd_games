extends CharacterBody2D
class_name BasePlayer

signal possesed

var speed = 300.0
var jump_velocity = -400.0
var facing_right: bool = true
@export var gravity_scale: float = 1.0
@export var sprite: AnimatedSprite2D
@export var to_flip: Node2D

func _input(event: InputEvent) -> void:
	if event.is_action("special_1"):
		action(event)
	elif event.is_action("special_2"):
		special(event)
		
func base_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity_scale

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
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
	print("AAAAAAAAAA")

func flip():
	pass

func action(event: InputEvent):
	pass

func special(event: InputEvent):
	pass
