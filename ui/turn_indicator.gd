extends Node

@export var team_label: Label
@export var arrow: AnimatedSprite2D
@export var turn_label: Label

@export var team_manager: TeamManager
@export var turn_manager: TurnManager

const TEAM_TO_POS: Dictionary[TeamManager.Team, Vector2] = {
	TeamManager.Team.PLAYER: Vector2(Game.CELL_SIZE_PX * 18.5, Game.CELL_SIZE_PX * 25.5),
	TeamManager.Team.ENEMY: Vector2(Game.CELL_SIZE_PX * 18.5, Game.CELL_SIZE_PX * 10.5),
}

const TEAM_TO_TEXT: Dictionary[TeamManager.Team, String] = {
	TeamManager.Team.PLAYER: "US",
	TeamManager.Team.ENEMY: "THEM",
}

const TEAM_TO_ARROW_ROTATION: Dictionary[TeamManager.Team, float] = {
	TeamManager.Team.PLAYER: deg_to_rad(135.0),
	TeamManager.Team.ENEMY: deg_to_rad(-135.0),
}

func _ready() -> void:
	_on_team_changed(team_manager.current_team)
	team_manager.team_changed.connect(_on_team_changed)
	_on_turn_changed(0)
	turn_manager.turn_changed.connect(_on_turn_changed)
	arrow.play()

func _on_team_changed(team: TeamManager.Team):
	team_label.text = TEAM_TO_TEXT[team]
	arrow.position = TEAM_TO_POS[team]
	arrow.rotation = TEAM_TO_ARROW_ROTATION[team]

func _on_turn_changed(turn: int):
	#turn_label.text = "%s %d" % ["DAY" if turn % 2 == 0 else "NIGHT", turn / 2]
	turn_label.text = "HOUR %d" % (turn / 2)
