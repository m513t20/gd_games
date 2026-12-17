extends Node2D

@onready var player_scene: PackedScene = preload("res://scenes/chrarcter/mage.tscn")
var posessed_path: String = "res://scenes/chrarcter/player_%s.tscn"
var player: BasePlayer

func _ready() -> void:
	player = player_scene.instantiate()
	GameWorld._set_player(player)
	GameWorld._set_world($World)
	$World.add_child(player)
	GameWorld._load_level("cave")
	player.possesed.connect(posses_character)

func posses_character(body: CharacterBody2D):
	var character_name = posessed_path % body.name.to_lower()
	var character_scene = load(character_name)
	var character_instance = character_scene.instantiate()
	player.queue_free()
	body.queue_free()
	character_instance.global_position = body.global_position
	add_child(character_instance)
