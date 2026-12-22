extends Node2D

const WIN_SCORE := 5

var scores := Vector2i.ZERO
var serve_direction: float = 1.0

var last_ball_x := 0.0
var stuck_time := 0.0

@onready var ball = $Ball
@onready var serve_timer: Timer = $ServeTimer
@onready var left_score: Label = $HUD/LeftScore
@onready var right_score: Label = $HUD/RightScore


func _ready() -> void:
	ball.goal_scored.connect(_on_goal_scored)
	serve_timer.timeout.connect(_on_serve_timeout)
	$Menu/Center/Buttons/Solo.pressed.connect(start_game.bind(true))
	$Menu/Center/Buttons/Duel.pressed.connect(start_game.bind(false))
	$LeftPaddle.set_physics_process(false)
	$RightPaddle.set_physics_process(false)
	$HUD.hide()
	ball.hide()


func start_game(solo: bool) -> void:
	scores = Vector2i.ZERO
	left_score.text = "0"
	right_score.text = "0"
	$LeftPaddle.position.y = 324
	$RightPaddle.position.y = 324
	$LeftPaddle.set_physics_process(true)
	$RightPaddle.set_physics_process(true)
	$RightPaddle.target = ball if solo else null
	$HUD/RightControls.text = "Компьютер" if solo else "↑ / ↓"
	$Menu.hide()
	$HUD.show()
	ball.show()
	serve_direction = -1.0 if randf() < 0.5 else 1.0
	_start_round()


func _on_goal_scored(player: int) -> void:
	if not serve_timer.is_stopped():
		return
	if player == 0:
		scores.x += 1
		serve_direction = 1.0
	else:
		scores.y += 1
		serve_direction = -1.0
	left_score.text = str(scores.x)
	right_score.text = str(scores.y)
	if scores.x == WIN_SCORE or scores.y == WIN_SCORE:
		var winner: String = "Левый игрок" if scores.x == WIN_SCORE else "Правый игрок"
		if scores.y == WIN_SCORE and $RightPaddle.target != null:
			winner = "Компьютер"
		$Menu/Center/Buttons/Title.text = "%s победил!  %d : %d" % [winner, scores.x, scores.y]
		$Menu.show()
		$HUD.hide()
		ball.hide()
		$LeftPaddle.set_physics_process(false)
		$RightPaddle.set_physics_process(false)
		return
	_start_round()


func _start_round() -> void:
	ball.reset(get_viewport_rect().size / 2.0)
	last_ball_x = ball.position.x
	stuck_time = 0.0
	serve_timer.start()


func _on_serve_timeout() -> void:
	ball.serve(serve_direction)
	
func _physics_process(delta: float) -> void:
	if $Menu.visible or not serve_timer.is_stopped():
		return
	
	if absf(ball.position.x - last_ball_x) >= 5.0:
		last_ball_x = ball.position.x
		stuck_time = 0
		return
		
	stuck_time += delta
	if stuck_time >= 2:
		_start_round()
