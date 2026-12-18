extends Area2D

@export var speed := 350.0
@export var spin := 12.0
@export var max_distance := 400.0
@export var damage := 5

var direction := Vector2.RIGHT
var flown := 0.0

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
		body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
		position += direction * speed * delta
		sprite.rotation += spin * delta
		flown += speed * delta
		if flown >= max_distance:
				queue_free()


func _on_body_entered(body: Node2D) -> void:
		if body == GameWorld.player:
				return
		if body.is_in_group("enemy"):
				body.take_damage(damage, global_position - direction * 20)
		queue_free()
