extends State
class_name Go_vertical

@export var sprite: AnimatedSprite2D
@export var player: CharacterBody2D
const SPEED = -300.0

func enter():
	sprite.play("go_down")
	
	

func update(delta: float):
	var direction := Input.get_axis("ui_down","ui_up")
	if direction:
		player.velocity.y = direction * SPEED
		if direction < 0:
			sprite.play("go_down")
		else:
			sprite.play("go_up")
	else: 
		player.velocity.y = move_toward(player.velocity.y,0,abs(SPEED))
		transition.emit(self,"stay_forward")
