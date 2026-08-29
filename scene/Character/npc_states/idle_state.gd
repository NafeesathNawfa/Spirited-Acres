extends NodeState

@export var character: CharacterBody2D
@export var animated_sprite: AnimatedSprite2D
@export var idle_state_time_interval: float = 3.0

@onready var idle_state_timer:Timer = Timer.new()

var idle_state_timeout:bool = false

func _ready() -> void:
	add_child(idle_state_timer)
	idle_state_timer.wait_time = idle_state_time_interval
	idle_state_timer.one_shot = true
	idle_state_timer.autostart = false
	idle_state_timer.start()

	idle_state_timer.timeout.connect(on_idle_state_timeout) 

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	pass


func _on_next_transitions() -> void:
	if idle_state_timeout:
		#print("Transitioning to walk")
		transition.emit("walk")


func _on_enter() -> void:
	animated_sprite.play("idle")
	
	idle_state_timeout = false
	idle_state_timer.start()
	#print("Idle state entered, timer started")


func _on_exit() -> void:
	animated_sprite.stop()
	idle_state_timer.stop()

func on_idle_state_timeout() ->void:
	#print("Idle timeout reached")
	idle_state_timeout = true
