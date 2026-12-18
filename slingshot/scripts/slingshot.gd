extends Node2D

signal hit

var active = false
var dragging = false
var flying = false
@onready var bird = $Projectile
@onready var origin = $Slingshot/LaunchPoint

func _input(event):
	if not active or flying:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = (get_global_mouse_position() - bird.position).length() <= 38
		elif dragging:
			dragging = false
			aim()
			var pull = origin.global_position - bird.position
			if pull.x < 12:
				bird.position = origin.global_position
				return
			flying = true
			bird.launch(pull * 9)

func aim():
	var pull = get_global_mouse_position() - origin.global_position
	if pull.x > 0:
		pull.x = 0
	if pull.y > 95:
		pull.y = 95
	if pull.length() > 140:
		pull = pull.normalized() * 140
	bird.position = origin.global_position + pull

func _process(_delta):
	if dragging:
		aim()
	if flying:
		$FollowCamera.follow(bird.position)

func on_break():
	hit.emit()
