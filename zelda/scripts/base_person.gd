extends CharacterBody2D
class_name BasePerson

enum Face {
	FRONT,
	BACK,
	LEFT,
	RIGHT
}
var facing: Face = Face.FRONT


func get_direction() -> String:
	var directions = {0:"front", 1:"back", 2:"left", 3:"right"}
	return directions[facing]
	
func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	move_and_slide()
