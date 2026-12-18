extends CanvasLayer

@onready var chest_grid: StorageGrid = $CenterContainer/PanelContainer/VBoxContainer/ChestGrid
@onready var bag_grid: StorageGrid = $CenterContainer/PanelContainer/VBoxContainer/BagGrid


func open(chest: ItemStorage) -> void:
	chest_grid.setup(chest)
	bag_grid.setup(Inventory)
	chest_grid.slot_clicked.connect(_on_slot_clicked)
	bag_grid.slot_clicked.connect(_on_slot_clicked)


func _on_slot_clicked(storage: ItemStorage, index: int, button: int) -> void:
	if button != MOUSE_BUTTON_LEFT:
		return
	var target: ItemStorage = chest_grid.storage if storage == Inventory else Inventory
	storage.transfer(index, target)
