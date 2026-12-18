extends Node


@onready var levels = {"test":"res://scenes/world/test.tscn",
	"cave":"res://scenes/world/cave/cave.tscn"
}
var world: Node2D = null
var player: BasePlayer = null
var current_level: Node2D

func _set_world(node: Node2D):
	world = node

func _set_player(character: BasePlayer):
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
		
