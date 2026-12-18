extends CharacterBody2D

signal goal_scored(player: int)

@export var speed: float = 400.0

@onready var shape: CircleShape2D = $CollisionShape2D.shape


func serve(direction: float) -> void:
	var angle := randf_range(-PI / 4, PI / 4)
	if direction < 0.0:
		angle += PI
	velocity = Vector2.from_angle(angle) * speed


func reset(center: Vector2) -> void:
	position = center
	velocity = Vector2.ZERO


func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		var collider := collision.get_collider() as Node2D
		if collider.is_in_group("left_goal"):
			velocity = Vector2.ZERO
			goal_scored.emit(1)
		elif collider.is_in_group("right_goal"):
			velocity = Vector2.ZERO
			goal_scored.emit(0)
		elif collider.is_in_group("paddles") and absf(collision.get_normal().x) > 0.5:
			var paddle_shape := collider.get_node("CollisionShape2D").shape as RectangleShape2D
			var offset := clampf((global_position.y - collider.global_position.y) / (paddle_shape.size.y / 2.0), -1.0, 1.0)
			var angle := offset * PI / 3.0
			velocity = Vector2(cos(angle) * collision.get_normal().x, sin(angle)) * speed
		else:
			velocity = velocity.bounce(collision.get_normal())


func _draw() -> void:
	draw_circle(Vector2.ZERO, shape.radius, Color.WHITE)
