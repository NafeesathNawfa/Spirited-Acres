extends Control
@onready var day_label: Label = $DayPanel/MarginContainer/DayLabel
@onready var time_label: Label = $TimePanel/MarginContainer/TimeLabel

@export var normal_speed:= 5
@export var fast_speed:= 50
@export var cheetah_speed := 100

func _ready() -> void:
	DayNightManager.time_tick.connect(on_time_tick)
	
func on_time_tick(day:int, hour:int, minute:int) -> void:
	day_label.text ="Day " + str(day)
	time_label.text = "%02d:%02d" % [hour, minute]

func _on_normal_speed_pressed() -> void:
	DayNightManager.game_speed = normal_speed


func _on_fast_forward_pressed() -> void:
	DayNightManager.game_speed = fast_speed


func _on_cheetah_speed_pressed() -> void:
	DayNightManager.game_speed = cheetah_speed
