extends CanvasLayer

@onready var result: Label = $CenterContainer/PanelContainer/VBoxContainer/Result
@onready var get_bread: Button = $CenterContainer/PanelContainer/VBoxContainer/Get_bread
@onready var give: Button = $CenterContainer/PanelContainer/VBoxContainer/Give
@onready var credit: Label = $CenterContainer/PanelContainer/VBoxContainer/Credit
@export var item: ItemData
func _ready() -> void:
	Inventory.changed.connect(_refresh)
	_refresh()
	get_bread.pressed.connect(_buy.bind(item))
	give.pressed.connect(_return_credit)
	


	
func _return_credit():
	if Inventory.credit > Inventory.coins:
		result.text = "Не хватает денег!"
		return
	Inventory.add_coins(-Inventory.credit)
	Inventory.add_credit(-Inventory.credit)
	result.text = "Долг погашен!"
	

func _buy(item: ItemData):
	var left = Inventory.add_item(item)
	if left > 0: 
		result.text = "Рюкзак полон!"
		return
	Inventory.add_credit(item.price)
	result.text = "Куплено %s" % item.display_name
	
func _refresh():
	credit.text = "Долг: %d" % Inventory.credit
