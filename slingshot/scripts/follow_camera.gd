extends Camera2D

func follow(target):
	if target.x > position.x and position.x < 1200:
		position.x = target.x
	if position.x > 1200:
		position.x = 1200
