class_name Player
extends CharacterBody2D

@onready var hit_component: HitComponent = $HitComponent
@export var current_tool:DataType.tools = DataType.tools.None
var player_direction:Vector2

func _ready() -> void:
	ToolManager.tool_selected.connect(on_tool_selected)
	
func on_tool_selected(tool: DataType.tools) -> void:
	current_tool = tool
	hit_component.curr_tool = tool
	#print("Current Tool:",current_tool)
