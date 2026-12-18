extends Area2D

@export var item: ItemData
@export var sprite_offset := Vector2.ZERO
@export var reach_offset := Vector2.ZERO
@export var reach_radius := 12.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var shape: CollisionShape2D = $CollisionShape2D

var player_near := false


func _ready() -> void:
	var key = str(get_path())
	if Inventory.taken.has(key):
		sprite.visible = false
	if item:
		sprite.texture = item.icon
	sprite.offset = sprite_offset
	shape.position = reach_offset
	var circle := CircleShape2D.new()
	circle.radius = reach_radius
	shape.shape = circle
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node) -> void:
	if body is CharacterBody2D:
		player_near = true


func _on_body_exited(body: Node) -> void:
	if body is CharacterBody2D:
		player_near = false


func _process(_delta: float) -> void:
	if not (player_near and item and Input.is_action_just_pressed("action")):
		return
		
	var key = str(get_path())
	if  not Inventory.taken.has(key):
		var left = Inventory.add_item(item)
		if left == 0:
			Inventory.taken[key] = true
			sprite.visible = false
			
	elif Inventory.remove_item(item):
		Inventory.taken.erase(key)
		sprite.visible = true
			
