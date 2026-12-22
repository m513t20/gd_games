extends Node2D

func _on_exit():
	get_tree().quit()

func _on_play():
	get_tree().paused = false
	hide()

func _ready() -> void:
	get_tree().paused = true

func _on_play_pressed() -> void:
	_on_play()

func _on_exit_pressed() -> void:
	_on_exit()
	
