extends Node2D

var level
var hits = 0
var elapsed = 0.0
@onready var menu = $Menu
@onready var hint = $HUD/Hint

func _ready():
	load_level()

func load_level():
	if level:
		level.queue_free()
	level = preload("res://scenes/level.tscn").instantiate()
	$World.add_child(level)
	level.hit.connect(on_hit)
	hits = 0
	elapsed = 0.0

func on_hit():
	hits += 1
	hint.text = "Разбито блоков: %d" % hits

func play():
	if level.flying:
		load_level()
	menu.visible = false
	hint.visible = true
	hint.text = "Потяни попугая влево и немного вниз, затем отпусти"
	level.active = true

func _process(delta):
	if menu.visible or not level.flying:
		return
	elapsed += delta
	if elapsed >= 3.5:
		hint.visible = false
		menu.result(hits)
