extends NodeState

@export var player: Player
@export var animated_sprite: AnimatedSprite2D

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	if player.player_direction == Vector2.RIGHT:
		animated_sprite.play("idle_right")
	elif player.player_direction== Vector2.LEFT:
		animated_sprite.play("idle_left")
	elif  player.player_direction == Vector2.UP:
		animated_sprite.play("idle_back")
	elif player.player_direction == Vector2.DOWN:
		animated_sprite.play("idle")
	else:
		animated_sprite.play("idle")

func _on_next_transitions() -> void:
	GameStateInput.movement_input()
	
	if GameStateInput.is_movement_input():
		transition.emit("Walk")
	
	var pressed_tool = GameStateInput.use_tool()
	
	if player.current_tool == DataType.tools.Axe && pressed_tool == "chopping":
		transition.emit("Chopping")
	elif player.current_tool == DataType.tools.Tilling && pressed_tool == "tilling":
		transition.emit("Tilling")
	elif player.current_tool == DataType.tools.Watering && pressed_tool == "watering":
		transition.emit("Watering")


func _on_enter() -> void:
	pass


func _on_exit() -> void:
	animated_sprite.stop()
