extends CanvasLayer

@onready var grid: StorageGrid = $PanelContainer/VBoxContainer/GridContainer
@onready var coins_label: Label = $PanelContainer/VBoxContainer/Coins


func _ready() -> void:
	grid.setup(Inventory)
	Inventory.changed.connect(_refresh)
	_refresh()
	visible = false


func _refresh() -> void:
	coins_label.text = "Монеты: %d" % Inventory.coins


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		visible = not visible
		get_viewport().set_input_as_handled()
