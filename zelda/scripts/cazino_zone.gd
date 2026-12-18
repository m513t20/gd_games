extends Area2D

var player_near := false
#const CasinoWindow := preload("res://scenes/casino_window.tscn")
@export var window_scene: PackedScene 
var window: CanvasLayer = null

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
		player_near = true


func _on_body_exited(body: Node) -> void:
	if body is CharacterBody2D:
		player_near = false
		_close()
		


func _process(_delta: float) -> void:
	if player_near and Input.is_action_just_pressed("action"):
		if window:
			_close()
		else:
			_open()
		
func _open() -> void:
	window = window_scene.instantiate()
	add_child(window)
	


func _close() -> void:
	if window == null:
		return
	window.queue_free()
	window = null
