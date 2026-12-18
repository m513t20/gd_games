extends CharacterBody2D

var target: Node2D

@export var speed: float = 500.0
@export var move_up: StringName = &"left_up"
@export var move_down: StringName = &"left_down"


func _physics_process(delta: float) -> void:
	velocity = Vector2(0.0, Input.get_axis(move_up, move_down) * speed)
	if target:
		velocity.y = clampf((target.position.y - position.y) * 3.0, -speed * 0.6, speed * 0.6)
	move_and_collide(velocity * delta)

