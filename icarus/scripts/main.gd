extends Node2D

@onready var icarus = $Icarus
@onready var obstacles = $Obstacles
@onready var score_label = $Score
@onready var obstacle_scene = preload("res://scenes/obstacle.tscn")
var last_spawned: Node2D
var score: int

const left_border: float = 0.0
const right_border: float = 1500.0
const distance: float = 400.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score = 0
	spawn_tube()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for obstacle in obstacles.get_children():
		if obstacle.position.x < left_border:
			obstacle.queue_free()
		
	if right_border - last_spawned.position.x >= distance:
		spawn_tube()

func spawn_tube():
	var obstacle_instance = obstacle_scene.instantiate()
	obstacle_instance.scale = Vector2(4,4)
	obstacle_instance.position = Vector2(2000, randi_range(0, 580))
	
	# сделать красивее
	var exit_area = obstacle_instance.get_child(2)
	exit_area.body_exited.connect(update_score)
	
	last_spawned = obstacle_instance
	obstacles.add_child(obstacle_instance)
	

func update_score(node: Node):
	if node == icarus:
		score += 1
		score_label.text = "Score: %s" % str(score)
