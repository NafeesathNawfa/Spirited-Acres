extends StaticBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var interactive_components: InteractiveComponents = $InteractiveComponents

func _ready() -> void:
	interactive_components.activated.connect(on_activated)
	interactive_components.disactivated.connect(on_disactivated)
	collision_layer = 1

func on_activated() -> void:
	animated_sprite.play("door_open")
	collision_layer = 2

func on_disactivated() -> void:
	animated_sprite.play("door_close")
	collision_layer = 1
