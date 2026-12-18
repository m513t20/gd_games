class_name ItemStorage
extends Node

signal changed

var slots: Array = []


func setup(size: int) -> void:
	slots.resize(size)
	slots.fill(null)


func add_item(item: ItemData, count := 1) -> int:
	for slot in slots:
		if count == 0:
			break
		if slot != null and slot.item == item and slot.count < item.max_stack:
			var put := mini(item.max_stack - slot.count, count)
			slot.count += put
			count -= put


	for i in slots.size():
		if count == 0:
			break
		if slots[i] == null:
			var put := mini(item.max_stack, count)
			slots[i] = {"item": item, "count": put}
			count -= put

	changed.emit()
	return count


func remove_from_slot(index: int, count := 1) -> void:
	var slot = slots[index]
	if slot == null:
		return
	slot.count -= count
	if slot.count <= 0:
		slots[index] = null
	changed.emit()


func count_of(item: ItemData) -> int:
	var total := 0
	for slot in slots:
		if slot != null and slot.item == item:
			total += slot.count
	return total


func swap(a: int, b: int) -> void:
	var tmp = slots[a]
	slots[a] = slots[b]
	slots[b] = tmp
	changed.emit()



func transfer(index: int, target: ItemStorage) -> void:
	var slot = slots[index]
	if slot == null:
		return
	var left := target.add_item(slot.item, slot.count)
	remove_from_slot(index, slot.count - left)

func remove_item(item: ItemData) -> bool:
	for i in slots.size():
		if  slots[i] != null and slots[i].item == item:
			remove_from_slot(i)
			return true
	return false
