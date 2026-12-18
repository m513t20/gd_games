extends CanvasLayer

@onready var balance: Label = $CenterContainer/PanelContainer/VBoxContainer/Balance
@onready var button: Button = $CenterContainer/PanelContainer/VBoxContainer/Button
@onready var result: Label = $CenterContainer/PanelContainer/VBoxContainer/Result
const BET := 5
const WIN_CHANCE := 0.4

func _ready() -> void:
	Inventory.changed.connect(_refresh)
	button.pressed.connect(_play)
	_refresh()


func _refresh():
	balance.text = "Balance %d" % Inventory.coins
	
func _play():
	if Inventory.coins < BET:
		result.text = "Не достаточно средств!"
		return
	if randf() < WIN_CHANCE:
		result.text = "Выигрышь +5!"
		Inventory.add_coins(BET)
		return
	result.text = "Проигрышь -5("
	Inventory.add_coins(-BET)
	
