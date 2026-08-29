class_name FeedComponent
extends Area2D

signal food_received(area: Area2D)

# In FeedComponent.gd
func _ready() -> void:
	area_entered.connect(_on_food_received)

func _on_food_received(area: Area2D) -> void:
	#print("FeedComponent._on_food_received called")
	food_received.emit(area)
