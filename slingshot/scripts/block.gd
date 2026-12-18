extends RigidBody2D

signal broken

var damaged = false
var elapsed = 0.0

func on_contact(body):
	if not damaged and body.is_in_group("projectile"):
		damaged = true
		$Sprite2D.texture = preload("res://assets/blocks/Wood elements/elementWood047.png")
		broken.emit()

func _process(delta):
	if damaged:
		elapsed += delta
		if elapsed >= 0.18:
			queue_free()
