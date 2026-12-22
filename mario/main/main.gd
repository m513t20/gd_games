extends Node2D

@onready var ui = $Ui/BaseUi
@onready var player_scene: PackedScene = preload("res://scenes/chrarcter/mage.tscn")
var posessed_path: String = "res://scenes/chrarcter/player_%s.tscn"
var player: BasePlayer

func _setup_mage():
	player.possesed.connect(posses_character.call_deferred)
	player.respawn.connect(spawn_player)
	player.health_updated.connect(ui.update_health)
	player.request_health_update()

func spawn_player():
	player = player_scene.instantiate()
	GameWorld._set_player(player)
	$World.add_child(player)
	_setup_mage()
	GameWorld.current_level._place_character(player)
	ui.update_controlls()

func posses_character(body: CharacterBody2D):
	var character_name = posessed_path % body.possesion_name.to_lower()
	var character_scene = load(character_name)
	var character_instance = character_scene.instantiate()
	player.queue_free()
	body.queue_free()
	character_instance.global_position = body.global_position
	add_child(character_instance)
	player = character_instance
	player.health_updated.connect(ui.update_health)
	player.unpossesed.connect(unposses_character)
	player.request_health_update()
	GameWorld._set_player(player)
	ui.update_controlls()

func unposses_character():
	var character_instance = player_scene.instantiate()
	character_instance.global_position = player.global_position
	
	# костыль - пофиксить если буду допиливать дальше 
	character_instance.global_position.y -= 20
	player.queue_free()
	add_child(character_instance)
	player = character_instance
	_setup_mage()
	GameWorld._set_player(player)
	ui.update_controlls()

func _on_menu_started() -> void:
	GameWorld._set_world($World)
	GameWorld._load_level("cave")
	ui.show()
	spawn_player()
