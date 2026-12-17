extends Node
const FILL_PERCENTAGE: float = 0.4
const ROCK_SCENE = preload("res://scene/rock.tscn")

@onready var rock_container: Node2D = $"rock container"
@onready var current_maps: Node2D = $maps
@onready var player: player = $player
@onready var ironlabel: Label = $"iron collected/ironlabel"
@onready var shop_layer: CanvasLayer = $"shop layer"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	generate_rocks() 
	_position_objects()



func _position_objects() -> void:
	var player_spawn: Marker2D = current_maps.get_node("playerspawn")
	player.reset(player_spawn.position)


func generate_rocks() -> void:
	#clear existing rocks
	for child in rock_container.get_children():
		child.queue_free()
	var ground_layer: TileMapLayer = current_maps.get_node("ground")
	var props_layer: TileMapLayer = current_maps.get_node("props")
	var ground_cells := ground_layer.get_used_cells()
	var available_cells := []

	
	
	for cell in ground_cells:
		var TileData = ground_layer.get_cell_tile_data(cell)
		if props_layer.get_cell_source_id(cell) != -1:
			continue
		if TileData and TileData.get_custom_data("can_spawn_rocks") == true:
			available_cells.append(cell )
		
	available_cells.shuffle()	   
	var num_rocks := int(available_cells.size() * FILL_PERCENTAGE)
	
	for i in range(num_rocks):
		var cell = available_cells[i]
		var rock = ROCK_SCENE.instantiate()
		
		var local_pos = ground_layer.map_to_local(cell)
		rock.global_position = local_pos
		rock_container.add_child(rock)
 
	
func _process(_delta):
	ironlabel.text =  str(Global.iron)
	


func _input(event):
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_E:
			$"shop layer/shop".visible = not $"shop layer/shop".visible
