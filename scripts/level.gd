extends Node
const FILL_PERCENTAGE: float = 0.4
@onready var rock_container: Node2D = $"rock container"
@onready var current_maps: Node2D = $maps

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_rocks()

func generate_rocks() -> void:
	#clear existing rocks
	for child in rock_container.get_children():
		child.queue_free()
	var ground_layer: TileMapLayer = current_maps.get_node("Ground")
	var props_layer: TileMapLayer = current_maps.get_node("Ground")
	var ground_cells := ground_layer.get_used_cells()
	var available_cells := []

	
	
	for cell in ground_cells:
		var TileData = ground_layer.get_cell_tile_data(cell)
		if props_layer.get_cell_source_id(cell) != -1:
			continue
		if TileData and TileData.get_custom_data("can_spawn_rocks") == true:
			available_cells.append(cell )
		
	available_cells.shuffle()	   
	var num_rocks := available_cells.size() * FILL_PERCENTAGE 
 
