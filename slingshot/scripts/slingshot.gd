extends Node2D

signal hit

var active = false
var dragging = false
var flying = false
@onready var bird = $Projectile
@onready var origin = $Slingshot/LaunchPoint
@onready var band = $Slingshot/Band

func _input(event):
	if not active or flying:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = (get_global_mouse_position() - bird.position).length() <= 38
		elif dragging:
			dragging = false
			aim()
			band.set_point_position(1, band.to_local(origin.global_position))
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
	band.set_point_position(1, band.to_local(bird.global_position))

func _process(_delta):
	if dragging:
		aim()
	if flying:
		$FollowCamera.follow(bird.position)

func on_break():
	hit.emit()
