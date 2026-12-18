extends Marker2D

@export var seller_scene: PackedScene
var seller: Node2D = null


func _ready() -> void:
	Inventory.changed.connect(_update)
	_update()



func _update():
	if Inventory.seller_angry and seller == null:
		seller = seller_scene.instantiate()
		add_child(seller)
	elif not Inventory.seller_angry and seller != null:
		seller.queue_free()
		seller = null
