extends ItemStorage

const SLOT_COUNT := 20

var coins := 50
var storages := {}     
var taken := {}
var credit := 0
var seller_angry := false


func _ready() -> void:
	setup(SLOT_COUNT)


func get_storage(id: String, size: int) -> ItemStorage:
	if not storages.has(id):
		var s := ItemStorage.new()
		s.setup(size)
		add_child(s)
		storages[id] = s
	return storages[id]


func add_coins(amount: int) -> void:
	coins += amount
	changed.emit()

func add_credit(amount: int) -> void:
	credit += amount
	if credit > 50:
		seller_angry = true
	elif credit == 0:
		seller_angry = false
	
	changed.emit()

func reset() -> void:
	setup(SLOT_COUNT)        
	coins = 50
	credit = 0
	seller_angry = false
	taken.clear()      
	for s in storages.values():
		s.queue_free()
	storages.clear()
