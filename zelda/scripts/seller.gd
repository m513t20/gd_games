extends CharacterBody2D

@onready var tree: AnimationTree = $AnimationTree
@onready var playback: AnimationNodeStateMachinePlayback = tree["parameters/playback"]

@export var speed := 120.0
@export var stop_distance := 50.0
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const MAX_HP := 100
var hp := MAX_HP
var facing := Vector2.DOWN

func _ready() -> void:
	tree.active = true
	_update_blend()
	
	
func _physics_process(delta: float) -> void:
	var player := GameWorld.player
	if not player:
		return
	var to_player =  player.global_position - global_position
	if to_player.length() > stop_distance:
		facing = to_player.normalized()
		velocity = facing * speed
		playback.travel("walk")
	else:
		velocity = Vector2.ZERO
		facing = to_player.normalized()
		playback.travel("idle")
	move_and_slide()
	_update_blend()
	
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	## Get the input direction and handle the movement/deceleration.
	## As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
#
	#move_and_slide()
	
func _update_blend() -> void:
	var blend := Vector2(facing.x, -facing.y)
	for state in ["idle", "walk", "run", "attack"]:
		tree.set("parameters/%s/blend_position" % state, blend)
