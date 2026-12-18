extends CharacterBody2D

@onready var tree: AnimationTree = $AnimationTree
@onready var playback: AnimationNodeStateMachinePlayback = tree["parameters/playback"]

@export var attack_range := 60.0
@export var attack_delay := 0.5
@export var attack_cooldown := 1.0
@export var damage := 10
@export var speed := 120.0
@export var stop_distance := 50.0

var windup := 0.0     
var cooldown := 0.0   

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var knockback := Vector2.ZERO
const MAX_HP := 150
var hp := MAX_HP
var facing := Vector2.DOWN

func _ready() -> void:
	add_to_group("enemy")
	tree.active = true
	_update_blend()
	
	
func _physics_process(delta: float) -> void:
	var player := GameWorld.player
	if not player:
		return
	var to_player =  player.global_position - global_position
	
	cooldown -= delta
	if knockback != Vector2.ZERO:
		velocity = knockback
		move_and_slide()
		knockback = knockback.move_toward(Vector2.ZERO, 1600 * delta)
		return
	if playback.get_current_node() == &"attack":
		return
		
	if to_player.length() <= attack_range:
		velocity = Vector2.ZERO
		facing = to_player.normalized()
		_update_blend()
		playback.travel("idle")
		if cooldown <= 0.0:
			windup += delta
			if windup > attack_delay:
				_attack(player)
		return
	
	windup = 0.0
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
	
func _attack(player: CharacterBody2D) -> void:
	windup = 0.0
	cooldown = attack_cooldown
	playback.travel("attack")
	tree.advance(0.0)
	player.take_damage(damage, global_position)
	
func _update_blend() -> void:
	var blend := Vector2(facing.x, -facing.y)
	for state in ["idle", "walk", "run", "attack"]:
		tree.set("parameters/%s/blend_position" % state, blend)
		
func take_damage(amount: int, from: Vector2): 
	hp = maxi(0,hp-amount)
	knockback = (global_position - from).normalized() * 400
	windup = 0.0
	if hp == 0:
		Inventory.add_credit(-Inventory.credit)
		
		
