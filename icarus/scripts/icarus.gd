extends CharacterBody2D

signal crashed

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Hand   le jump.
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY

	if velocity.y > 0.0:
		sprite.play("default")
	else:
		sprite.play("fly")

	move_and_slide()

	if get_slide_collision_count() > 0:
		crashed.emit()
		get_tree().reload_current_scene()
		#print("Столкновение! Игра на паузе.")
