class_name TeamManager
extends Node

enum Team {
	PLAYER,
	ENEMY
}

signal team_changed(team: Team)

var current_team := Team.PLAYER :
	set(value):
		current_team = value
		team_changed.emit(value)

func is_player_turn() -> bool:
	return current_team == Team.PLAYER
