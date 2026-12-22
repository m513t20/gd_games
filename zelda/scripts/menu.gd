extends Control

@onready var play_button: Button = $CenterContainer/VBoxContainer/PlayButton


func _ready() -> void:
		play_button.pressed.connect(_play)


func _play() -> void:
		Inventory.reset()
		get_tree().change_scene_to_file("res://scenes/main.tscn")
