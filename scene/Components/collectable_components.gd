class_name CollectableComponents
extends Area2D

@export var collectable_name: String

func _ready() -> void:
	set_deferred("monitoring",false)
	await get_tree().create_timer(0.4).timeout
	set_deferred("monitoring", true)

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		InventoryManager.add_collectables(collectable_name)
		#print("Collected: ",collectable_name)
		get_parent().queue_free()
