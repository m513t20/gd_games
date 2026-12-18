extends Node2D

signal checkpoint_activate

@onready var checkpoints = $Checkpoints
@onready var enemies = $Enemies
@onready var checkpoint_id: int = 0

func _place_character(character: CharacterBody2D):
	var checkpoint = checkpoints.get_child(checkpoint_id)
	character.global_position = checkpoint.global_position

func checkpoint_area_passed(body: Node2D, source: Area2D) -> void:
	if body is not BasePlayer:
		return
	checkpoint_id = source.checkpoint_id
	source.queue_free()


func _on_pit_body_entered(body: Node2D) -> void:
	if body.has_method("die"):
		body.die()

func _on_spawn_trigger_body_entered(body: Node2D, source: Area2D) -> void:
	if not body is BasePlayer:
		return
	_spawn.call_deferred(source)

func _spawn(source: Area2D) -> void:
	var scene_instance = source.enemy_scene.instantiate()
	enemies.add_child(scene_instance)
	source.queue_free()

func _on_game_over_body_entered(body: Node2D) -> void:
	if not body is BasePlayer:
		return
	get_tree().reload_current_scene()
