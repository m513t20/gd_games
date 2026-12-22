extends Node2D

@onready var action_label = $Controls/VBoxContainer/Action/Label
@onready var special_label = $Controls/VBoxContainer/Special/Label

@export var health_texture: Texture2D
@export var lost_health_texture: Texture2D

func update_health(max_health, current_health):
	var contiainer: HBoxContainer = $Panel/HBoxContainer
	if contiainer: 
		for child in contiainer.get_children():
			child.queue_free()
			
		for i in current_health:
			var health = TextureRect.new() 
			health.texture = health_texture
			health.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			health.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			health.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
			health.size_flags_vertical = Control.SIZE_EXPAND_FILL
			contiainer.add_child(health)
		for i in max_health - current_health:
			var health = TextureRect.new() 
			health.texture = lost_health_texture
			health.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			health.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
			health.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
			health.size_flags_vertical = Control.SIZE_EXPAND_FILL
			contiainer.add_child(health)

func update_controlls():
	action_label.text = GameWorld.player.action_desc
	special_label.text = GameWorld.player.special_desc
