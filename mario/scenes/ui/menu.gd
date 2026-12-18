extends Node2D

signal started

func _on_exit():
	get_tree().quit()

func _on_play():
	started.emit()
	hide()
	
func _on_play_pressed() -> void:
	_on_play()

func _on_exit_pressed() -> void:
	_on_exit()
	
