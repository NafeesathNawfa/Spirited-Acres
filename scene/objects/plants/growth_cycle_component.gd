class_name GrowthCycleComponent
extends Node

@export var curr_growth_state: DataType.Growth_State = DataType.Growth_State.Germination
@export_range(5,365) var days_until_harvest: int = 7

signal crop_maturity
signal crop_harvest

var is_watered: bool
var starting_day: int
var current_day: int

func _ready() -> void:
	DayNightManager.time_tick_day.connect(on_time_tick_day)

func on_time_tick_day(day: int) -> void:
	if is_watered:
		if starting_day == 0:
			starting_day = day
			
		growth_states(starting_day,day)
		growth_harvest(starting_day,day)
		
func growth_states(starting_day:int, current_day:int) -> void:
	if curr_growth_state == DataType.Growth_State.Maturity:
		return
	
	var num_states = 5
	
	var growth_days_passed = (current_day - starting_day) % num_states
	var state_index = growth_days_passed % num_states + 1
	
	curr_growth_state = state_index
	var name = DataType.Growth_State.keys()[curr_growth_state]
	
	if curr_growth_state == DataType.Growth_State.Maturity:
		crop_maturity.emit()
	

func growth_harvest(starting_day:int, current_day:int) -> void:
	if curr_growth_state == DataType.Growth_State.Harvesting:
		return
	
	var days_passed = (current_day - starting_day) % days_until_harvest
	
	if days_passed == days_until_harvest - 1:
		curr_growth_state = DataType.Growth_State.Harvesting
		crop_harvest.emit()
		
func get_current_growth_state() -> DataType.Growth_State:
	return curr_growth_state
