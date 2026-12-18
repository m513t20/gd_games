extends CanvasLayer

@export var goods: Array[ItemData]
@onready var balance: Label = $CenterContainer/PanelContainer/VBoxContainer/Balance
@onready var bag_grid: StorageGrid = $CenterContainer/PanelContainer/VBoxContainer/GridBag
@onready var buy_list: VBoxContainer = $CenterContainer/PanelContainer/VBoxContainer/BuyList
@onready var result: Label = $CenterContainer/PanelContainer/VBoxContainer/Result
func _ready() -> void:
	Inventory.changed.connect(_refresh)
	_refresh()
	bag_grid.setup(Inventory)
	bag_grid.slot_clicked.connect(_sell)
	for item in goods:
		var button := Button.new()
		button.text = "%s — %d" % [item.display_name, item.price]
		buy_list.add_child(button)
		button.pressed.connect(_buy.bind(item))

func _refresh():
	balance.text = "Balance %d" % Inventory.coins
	
	
func _buy(item: ItemData):
	if item.price > Inventory.coins:
		result.text = "Не хватает денег!"
		return
	var left = Inventory.add_item(item)
	if left > 0: 
		result.text = "Рюкзак полон!"
		return
	Inventory.add_coins(-item.price)
	result.text = "Куплено %s" % item.display_name
	
func _sell(storage: ItemStorage, index: int, button: int) -> void:
	if button != MOUSE_BUTTON_LEFT:
		return
	var slot = storage.slots[index]
	if slot == null:
		return
	var item = slot.item
	Inventory.add_coins(item.price/2)
	storage.remove_from_slot(index)
	result.text = " Продан %s + %d монет" % [item.display_name, item.price/2]
