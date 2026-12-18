extends RigidBody2D

func launch(force):
	freeze = false
	apply_central_impulse(force)
