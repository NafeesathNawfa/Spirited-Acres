class_name InteractiveComponents
extends Area2D

signal activated
signal disactivated


func _on_body_entered(body: Node2D) -> void:
	activated.emit()

func _on_body_exited(body: Node2D) -> void:
	disactivated.emit()
