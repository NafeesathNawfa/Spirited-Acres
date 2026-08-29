extends Node

func _ready() -> void:
	call_deferred("enable_tool_buttons")


func enable_tool_buttons() -> void:
	ToolManager.enable_tool_button(DataType.tools.Tilling)
	ToolManager.enable_tool_button(DataType.tools.Watering)
	ToolManager.enable_tool_button(DataType.tools.plantCorn)
	ToolManager.enable_tool_button(DataType.tools.plantTomato)
