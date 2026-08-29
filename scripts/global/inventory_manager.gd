extends Node

var inventory: Dictionary = {}
signal inventory_changed

func add_collectables(collectable_name: String) -> void:
	if not inventory.has(collectable_name):
		inventory[collectable_name] = 0
	
	if inventory[collectable_name] == null:
		inventory[collectable_name] = 1
	else:
		inventory[collectable_name] +=1
	#print("Value: ",inventory[collectable_name])
	#print("Signal emitted")
	inventory_changed.emit()

	
func remove_collectable(collectable_name: String) -> void:
	if inventory[collectable_name] == null:
		inventory[collectable_name] = 0
	else:
		if inventory[collectable_name] > 0:
			inventory[collectable_name] -= 1
	
	inventory_changed.emit()
