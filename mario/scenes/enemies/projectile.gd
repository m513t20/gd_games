extends Area2D

@onready var sprite = $Sprite2D
@onready var shape = $CollisionShape2D

@export var speed: float = 200.0
@export var time_of_life = 10.0
var facing_right: bool = true
var is_paried: bool = false
var collision_abs_position_x: float

func _ready() -> void:
	collision_abs_position_x = abs(shape.position.x)
	update_facing()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.x += delta * speed if facing_right else -delta * speed
	time_of_life -= delta
	if time_of_life <= 0:
		queue_free()

func update_facing() -> void:
	sprite.flip_h = facing_right
	shape.position.x = collision_abs_position_x if facing_right else -collision_abs_position_x

func parry():
	is_paried = true
	facing_right = not facing_right
	update_facing()

func _on_body_entered(body: Node2D) -> void:
	if body is BasePlayer:
		if is_paried:
			return
		else:
			body.damage()
	elif body is CharacterBody2D and is_paried and body.has_method("die"):
		body.die.call_deferred()
	elif body is StaticBody2D and is_paried and body.has_method("destroy"):
		body.destroy()
	queue_free()
