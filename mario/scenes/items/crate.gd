extends StaticBody2D

func destroy() -> void:
	set_physics_process(false)
	queue_free()
