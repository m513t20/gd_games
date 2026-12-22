extends CharacterBody2D
class_name BaseActor

@export var sprite: AnimatedSprite2D
@export var to_flip: Node2D

var facing_right: bool = true

func flip():
	to_flip.scale.x = 1 if facing_right else -1
	
func die():
	pass
