class_name TurnManager
extends Node

signal turn_changed(turn: int)

@export var team_manager: TeamManager
@export var placement_grid: PlacementGrid

var current_turn := 0 :
	set(value):
		current_turn = value
		turn_changed.emit(value)

func process_turn():
	team_manager.current_team = (team_manager.current_team + 1) % TeamManager.Team.size()
	current_turn += 1
