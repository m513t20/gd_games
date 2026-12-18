extends Node2D

@export var size: Vector2i = Vector2i(24, 14)

@onready var water: TileMapLayer = $Water
@onready var ground: TileMapLayer =  $Ground
@onready var decorations: TileMapLayer = $Decorations
@onready var teleport: Node2D = $Teleport
var map: Array[Array]
var entrance_cell: Vector2i


var trees: Array[Vector2i] = [Vector2i(0,0),Vector2i(1,0),Vector2i(3,0),Vector2i(0,3),Vector2i(1,3)]


func _ready() -> void:
	_generate()
	_render(map)
	_place_teleport()


func _place_character(character: CharacterBody2D) -> void:
	character.global_position = _cell_position(entrance_cell + Vector2i(0, 2))

func punch_tree(from: Vector2, facing: Vector2) -> void:
	for cell in decorations.get_used_cells():
		var to_tree := _cell_position(cell) + Vector2(0, 12) - from
		if to_tree.length() <= 75 and facing.dot(to_tree.normalized()) > 0.5:
			fade_out(cell)
			decorations.erase_cell(cell)
			Inventory.add_coins(1)
			return


func _generate() -> void:
	while true:
		map = MapGen._perlin(size)
		for x in size.x:
			map[0][x] = 0
			map[size.y - 1][x] = 0
		for y in size.y:
			map[y][0] = 0
			map[y][size.x - 1] = 0
		MapGen._decorate(map, 0.1)
		if _find_entrance():
			return


func _find_entrance() -> bool:
	var land := 0
	for row in map:
		land += row.size() - row.count(0)
	if land < size.x * size.y * 0.4:
		return false

	var area: Array = MapGen._get_free_cels_biggest_area(map.duplicate(true))
	for cell in area:
		if cell.y >= 3 and _is_inner(cell) and _is_inner(cell + Vector2i(0, 1)) and _is_inner(cell + Vector2i(0, 2)):
			entrance_cell = cell
			for dy in range(-1, 4):
				for dx in range(-1, 2):
					var y := clampi(cell.y + dy, 0, size.y - 1)
					if map[y][cell.x + dx] == 2:
						map[y][cell.x + dx] = 1
			return true
	return false


func _is_inner(cell: Vector2i) -> bool:
	for dy in [-1, 0, 1]:
		for dx in [-1, 0, 1]:
			var n := cell + Vector2i(dx, dy)
			if n.x < 0 or n.y < 0 or n.x >= size.x or n.y >= size.y or map[n.y][n.x] == 0:
				return false
	return true


func _render(map: Array[Array]):
	water.clear()
	ground.clear()
	decorations.clear()
	var ground_cells: Array[Vector2i] = []
	for y in size.y:
		for x in size.x:
			var pos = Vector2i(x,y)
			water.set_cell(pos,0,Vector2i(0,0))
			if map[y][x]>0:
				ground_cells.append(pos)
			if map[y][x] == 2:
				decorations.set_cell(pos, 1, trees.pick_random())
	ground.set_cells_terrain_connect(ground_cells,0,0)


func _place_teleport():
	teleport.position = _cell_position(entrance_cell)


func _cell_position(cell: Vector2i) -> Vector2:
	return ground.map_to_local(cell) * ground.scale


func fade_out(cell: Vector2i) -> void:
	var source := decorations.tile_set.get_source(decorations.get_cell_source_id(cell)) as TileSetAtlasSource
	var tree := Sprite2D.new()
	tree.texture = source.texture
	tree.region_enabled = true
	tree.region_rect = source.get_tile_texture_region(decorations.get_cell_atlas_coords(cell))
	tree.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	tree.scale = decorations.scale
	tree.position = _cell_position(cell)
	add_child(tree)

	var tween := tree.create_tween()
	tween.tween_property(tree, "modulate:a", 0.0, 0.5)
	tween.tween_callback(tree.queue_free)
