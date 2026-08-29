extends Node

var selected_tool :DataType.tools = DataType.tools.None

signal tool_selected(tool: DataType.tools)
signal enable_tool(tool: DataType.tools)

func select_tool (tool: DataType.tools) -> void:
	tool_selected.emit(tool)
	selected_tool = tool

func enable_tool_button(tool : DataType.tools) -> void:
	enable_tool.emit(tool)
