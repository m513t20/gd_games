extends State
class_name Go_horisontal

@export var sprite: AnimatedSprite2D
@export var player: BasePerson
const SPEED = -300.0

func enter():
	sprite.play("idle_" + player.get_direction())
	

func update(delta: float):
	var direction_x := Input.get_axis("ui_right","ui_left")
	var direction_y := Input.get_axis("ui_down","ui_up")
	sprite.play("idle_" + player.get_direction())
	
	if direction_x:
		player.velocity.x = direction_x * SPEED
		player.facing = player.Face.LEFT if direction_x > 0 else player.Face.RIGHT
		
	elif direction_y:	
		player.velocity.y = direction_y * SPEED
		player.facing =  player.Face.LEFT if direction_y > 0 else player.Face.RIGHT
		
		sprite.play("idle_" + player.get_direction())
	else: 
		player.velocity.x = move_toward(player.velocity.x,0,abs(SPEED))
		transition.emit(self,"stay_forward")
