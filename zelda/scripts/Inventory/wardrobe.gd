extends Node2D

const ChestWindowScene := preload("res://scenes/chest_window.tscn")

@export var chest_id := "wardrobe"
@export var slot_count := 12

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var player_near := false
var window: CanvasLayer = null


func _ready() -> void:
	$Area2D.body_entered.connect(_on_body_entered)
	$Area2D.body_exited.connect(_on_body_exited)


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
	anim.play("open")
	window = ChestWindowScene.instantiate()
	add_child(window)
	window.open(Inventory.get_storage(chest_id, slot_count))


func _close() -> void:
	if window == null:
		return
	window.queue_free()
	window = null
	anim.play_backwards("open")
