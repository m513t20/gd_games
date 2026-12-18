extends CharacterBody2D

@export var walk_speed := 80.0
@export var run_speed := 150.0

@onready var tree: AnimationTree = $AnimationTree
@onready var playback: AnimationNodeStateMachinePlayback = tree["parameters/playback"]
@onready var helthBar: ProgressBar = $CanvasLayer/Helthbar
@onready var hp_label: Label = $CanvasLayer/Helthbar/Value

var facing := Vector2.DOWN

signal hp_changed

const MAX_HP := 100
var hp := MAX_HP

func _ready() -> void:
	tree.active = true
	hp_changed.connect(_update_hp_bar)
	_update_hp_bar()
	_update_blend()
	



func _physics_process(_delta: float) -> void:
	if playback.get_current_node() == &"attack":
		return

	if Input.is_action_just_pressed("attack"):
		facing = _mouse_side()
		_update_blend() 
		velocity = Vector2.ZERO
		playback.travel("attack")
		tree.advance(0.0) 
		return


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
	
func take_damage(amount: int): 
	hp = maxi(0,hp-amount)
	hp_changed.emit()

func _update_hp_bar():
	helthBar.value = hp
	hp_label.text = str(hp)
