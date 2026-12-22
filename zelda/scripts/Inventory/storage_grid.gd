class_name StorageGrid
extends GridContainer

signal slot_clicked(storage: ItemStorage, index: int, button: int)

const SlotScene := preload("res://scenes/slot.tscn")

var storage: ItemStorage
var slot_nodes: Array = []


func setup(new_storage: ItemStorage) -> void:
	storage = new_storage
	for i in storage.slots.size():
		var slot := SlotScene.instantiate()
		slot.index = i
		slot.clicked.connect(_on_slot_clicked)
		add_child(slot)
		slot_nodes.append(slot)
	storage.changed.connect(refresh)
	refresh()


func refresh() -> void:
	for i in slot_nodes.size():
		slot_nodes[i].set_data(storage.slots[i])


func _on_slot_clicked(index: int, button: int) -> void:
	slot_clicked.emit(storage, index, button)
