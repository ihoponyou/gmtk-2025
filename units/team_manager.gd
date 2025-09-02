class_name TeamManager
extends Node

signal team_changed(team: Team)

@export var player_team: Team
@export var teams: Array[Team] = []

var _current_team_index := 0

func _ready() -> void:
	if teams.size() < 2:
		for child in get_children():
			if child in teams:
				continue
			print("%s was not in predefined teams array" % child.name)
			teams.append(child)

var current_team := player_team :
	set(value):
		current_team = value
		team_changed.emit(value)

func is_player_turn() -> bool:
	return current_team == player_team

func next_team():
	_current_team_index = (team_manager.current_team + 1) % TeamManager.Team.size()
