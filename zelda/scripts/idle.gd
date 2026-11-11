extends State
class_name Stay_forward

@export var sprite: AnimatedSprite2D
@export var player: BasePerson

func enter():
	sprite.play("idle_" + player.get_direction())
	
	

func update(delta: float):
	if Input.get_axis("ui_down","ui_up",) or Input.get_axis("ui_right","ui_left"):
		transition.emit(self,"Walk")
