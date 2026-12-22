extends PanelContainer

signal clicked(index: int, button: int)

var index := 0

@onready var icon: TextureRect = $Icon
@onready var count_label: Label = $Count


func set_data(data) -> void:
	if data == null:
		icon.texture = null
		count_label.text = ""
		tooltip_text = ""
		return

	icon.texture = data.item.icon
	count_label.text = str(data.count) if data.count > 1 else ""
	tooltip_text = data.item.display_name


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		clicked.emit(index, event.button_index)
