class_name CropCursorComponent
extends Node
@export var tilled_dirt: TileMapLayer
var player: Player

var corn_plant_scene = preload("res://scene/objects/plants/corn.tscn")
var tomato_plant_scene = preload("res://scene/objects/plants/tomato.tscn")

var mouse_position: Vector2
var cell_position: Vector2i
var cell_source_id: int
var local_cell_position: Vector2
var distance: float

func _ready() -> void:
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("remove_dirt"):
		if ToolManager.selected_tool == DataType.tools.Tilling:
			get_cell_under_mouse()
			remove_crop()
	elif event.is_action_pressed("tilling"):
		if ToolManager.selected_tool == DataType.tools.plantCorn or ToolManager.selected_tool == DataType.tools.plantTomato:
			get_cell_under_mouse()
			add_crop()


func get_cell_under_mouse() -> void:
	mouse_position = tilled_dirt.get_local_mouse_position()
	cell_position = tilled_dirt.local_to_map(mouse_position)
	cell_source_id = tilled_dirt.get_cell_source_id(cell_position)
	local_cell_position = tilled_dirt.map_to_local(cell_position)
	distance = player.global_position.distance_to(local_cell_position)

func add_crop() -> void:
	if distance < 20.0 and cell_source_id!=-1 and not has_crop_at(local_cell_position):
		if ToolManager.selected_tool == DataType.tools.plantCorn:
			var corn_instance = corn_plant_scene.instantiate() as Node2D
			corn_instance.global_position = local_cell_position
			get_parent().find_child("CropFields").add_child(corn_instance)
			
		elif ToolManager.selected_tool == DataType.tools.plantTomato:
			var tomato_instance = tomato_plant_scene.instantiate() as Node2D
			tomato_instance.global_position = local_cell_position
			get_parent().find_child("CropFields").add_child(tomato_instance)

func has_crop_at(target_position: Vector2) -> bool:
	var crop_nodes = get_parent().find_child("CropFields").get_children()
	for node: Node2D in crop_nodes:
		if node.global_position == target_position:
			return true
	return false

func remove_crop() -> void:
	if distance <= 20.0:
		var crop_nodes = get_parent().find_child("CropFields").get_children()
		
		for node: Node2D in crop_nodes:
			if node.global_position == local_cell_position:
				node.queue_free()
	
