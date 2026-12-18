extends Node2D



@export var destination: String = ""


var entered = false
var timer: SceneTreeTimer = null
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		entered = true
		

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		if timer:
			timer = null
		entered = false
func _teleport(t: SceneTreeTimer):
	if t != timer:
		return
	GameWorld._load_level(destination)
	timer = null
	
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if entered and not timer:
		if destination:
			timer = get_tree().create_timer(1.0)
			timer.timeout.connect(_teleport.bind(timer))
