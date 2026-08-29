class_name HurtComponent
extends Area2D

@export var tool: DataType.tools = DataType.tools.None
signal hurt


func _on_area_entered(area: Area2D) -> void:
	var hit_component = area as HitComponent
	
	if tool == hit_component.curr_tool:
		hurt.emit(hit_component.hit_damage)
