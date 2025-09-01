class_name TurnManager
extends Node

signal turn_changed(turn: int)

@export var team_manager: TeamManager

var current_turn := 0 :
	set(value):
		current_turn = value
		turn_changed.emit(value)

func is_player_turn() -> bool:
	return team_manager.current_team == TeamManager.Team.PLAYER

func process_turn():
	for unit: Unit in get_tree().get_nodes_in_group("unit"):
		if unit.type == Unit.UnitType.FORT:
			continue
		if unit.team != team_manager.current_team:
			continue
		if unit.health.get_amount() <= 0:
			unit.queue_free()
			continue
		unit.take_turn()

	if team_manager.current_team == TeamManager.Team.ENEMY:
		# do ai
		pass

	# get player to place units/buildings

	team_manager.current_team = (team_manager.current_team + 1) % TeamManager.Team.size()
	current_turn += 1
