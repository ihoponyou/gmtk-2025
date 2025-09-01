extends Button

@export var timer: Timer
@export var fast_toggle: CheckButton
@export var turn_manager: TurnManager

var _fast_mode := false

func _ready() -> void:
	fast_toggle.toggled.connect(func (on: bool):
		_fast_mode = on
		$AudioStreamPlayer.play())

func _pressed() -> void:
	$AudioStreamPlayer.play()
	turn_manager.process_turn()
	
	if not turn_manager.is_player_turn():
		disabled = true
		
		if not _fast_mode:
			timer.start()
			await timer.timeout
		turn_manager.process_turn()
		
		disabled = false
