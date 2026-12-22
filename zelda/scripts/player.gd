extends CharacterBody2D

@export var walk_speed := 80.0
@export var run_speed := 150.0
@export var bread: ItemData


@onready var tree: AnimationTree = $AnimationTree
@onready var playback: AnimationNodeStateMachinePlayback = tree["parameters/playback"]
@onready var helthBar: ProgressBar = $CanvasLayer/Helthbar
@onready var hp_label: Label = $CanvasLayer/Helthbar/Value

var facing := Vector2.DOWN

signal hp_changed

var knockback := Vector2.ZERO

const BreadScene := preload("res://scenes/bread_projective.tscn")
const MAX_HP := 100
var hp := MAX_HP

func _ready() -> void:
	tree.active = true
	hp_changed.connect(_update_hp_bar)
	_update_hp_bar()
	_update_blend()


func _physics_process(delta: float) -> void:

	if knockback != Vector2.ZERO:
		velocity = knockback
		move_and_slide()
		knockback = knockback.move_toward(Vector2.ZERO, 1600 * delta)
		return

	if playback.get_current_node() == &"attack":
		return

	if Input.is_action_just_pressed("attack"):
		facing = _mouse_side()
		_update_blend()
		velocity = Vector2.ZERO
		playback.travel("attack")
		tree.advance(0.0)
		_punch()
		return

	if Input.is_action_just_pressed("throw"):
		_throw()

	var direction := Input.get_vector("left", "right", "up", "down")
	var state := &"idle"
	var speed := 0.0

	if direction != Vector2.ZERO:
		facing = direction
		var running := Input.is_action_pressed("run")
		state = &"run" if running else &"walk"
		speed = run_speed if running else walk_speed

	velocity = direction * speed
	_update_blend()
	playback.travel(state)
	move_and_slide()


func _update_blend() -> void:
	var blend := Vector2(facing.x, -facing.y)
	for state in ["idle", "walk", "run", "attack"]:
		tree.set("parameters/%s/blend_position" % state, blend)

func _mouse_side() -> Vector2:
	var to_mouse := get_global_mouse_position() - global_position
	if absf(to_mouse.x) > absf(to_mouse.y):
		return Vector2(signf(to_mouse.x), 0.0)
	return Vector2(0.0, signf(to_mouse.y))

func take_damage(amount: int, from: Vector2):
	hp = maxi(0,hp-amount)
	knockback = (global_position - from).normalized() * 400
	hp_changed.emit()
	if hp == 0:
		get_tree().change_scene_to_file.call_deferred("res://scenes/menu.tscn")

func _update_hp_bar():
	helthBar.value = hp
	hp_label.text = str(hp)

func _punch() -> void:
	for enemy in get_tree().get_nodes_in_group("enemy"):
		var to_enemy: Vector2 = enemy.global_position - global_position
		if to_enemy.length() <= 70 and facing.dot(to_enemy.normalized()) > 0.5:
			enemy.take_damage(10, global_position)
	var level := GameWorld.current_level
	if level.has_method("punch_tree"):
		level.punch_tree(global_position, facing)

func _throw() -> void:
	if not Inventory.remove_item(bread):
		return
	var loaf := BreadScene.instantiate()
	loaf.direction = (get_global_mouse_position() - global_position).normalized()
	GameWorld.current_level.add_child(loaf)
	loaf.global_position = global_position + Vector2(0, -30)
