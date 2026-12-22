extends Node


@onready var levels = {"apartment":"res://scenes/apartment.tscn",
						"street":"res://scenes/street.tscn",
						"park":"res://scenes/park.tscn"}
var current_name := ""
var world: Node2D = null
var player: CharacterBody2D = null
var current_level: Node2D

func _set_world(node: Node2D):
	world = node
	current_level = null
	current_name = ""


func _set_player(character: CharacterBody2D):
	player = character

func _load_level(name: String):
	if current_level:
		world.remove_child(current_level)
		current_level.queue_free()
	var node: Node2D = load(levels[name]).instantiate()
	current_level = node
	if world:
		world.add_child(node)
		world.move_child(node, 0)
	if player:
		node._place_character(player)
		if name == "street" and current_name == "park":
			player.global_position = node.get_node("ParkEntrance").global_position + Vector2(0, 90)
	current_name = name
	if name == "apartment":
		Inventory.seller_angry = false
