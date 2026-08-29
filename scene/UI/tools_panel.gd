extends PanelContainer

@onready var tool_axe: Button = $MarginContainer/HBoxContainer/ToolAxe
@onready var tool_tilling: Button = $MarginContainer/HBoxContainer/ToolTilling
@onready var watering_can: Button = $"MarginContainer/HBoxContainer/watering Can"
@onready var corn: Button = $MarginContainer/HBoxContainer/Corn
@onready var tomato: Button = $MarginContainer/HBoxContainer/Tomato

func _ready() -> void:
	ToolManager.enable_tool.connect(on_enable_tool_button)
	tool_tilling.disabled = true
	tool_tilling.focus_mode = Control.FOCUS_NONE
	
	watering_can.disabled = true
	watering_can.focus_mode = Control.FOCUS_NONE
	
	corn.disabled = true
	corn.focus_mode = Control.FOCUS_NONE
	
	tomato.disabled = true
	tomato.focus_mode = Control.FOCUS_NONE

func _on_tool_axe_pressed() -> void:
	ToolManager.select_tool(DataType.tools.Axe)


func _on_tool_tilling_pressed() -> void:
	ToolManager.select_tool(DataType.tools.Tilling)


func _on_watering_can_pressed() -> void:
	ToolManager.select_tool(DataType.tools.Watering)



func _on_corn_pressed() -> void:
	ToolManager.select_tool(DataType.tools.plantCorn)


func _on_tomato_pressed() -> void:
	ToolManager.select_tool(DataType.tools.plantTomato)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			ToolManager.select_tool(DataType.tools.None)
			tool_axe.release_focus()
			tool_tilling.release_focus()
			watering_can.release_focus()
			corn.release_focus()
			tomato.release_focus()

func on_enable_tool_button(tool: DataType.tools) -> void:
	if tool == DataType.tools.Tilling:
		tool_tilling.disabled = false
		tool_tilling.focus_mode = Control.FOCUS_ALL
	elif tool == DataType.tools.Watering:
		watering_can.disabled = false
		watering_can.focus_mode = Control.FOCUS_ALL
	elif tool == DataType.tools.plantCorn:
		corn.disabled = false
		corn.focus_mode = Control.FOCUS_ALL
	elif tool == DataType.tools.plantTomato:
		tomato.disabled = false
		tomato.focus_mode = Control.FOCUS_ALL
