extends Control


var _no_of_pills: int = 0
var _colleted_pills: int = 0
var _time: float = 0.0
var _game_over: bool = false

@onready var score_label: Label = $MarginContainer/HBoxContainer/ScoreLabel
@onready var timer_label: Label = $MarginContainer/TimerLabel
@onready var exit_label: Label = $MarginContainer/ExitLabel
@onready var game_over: PanelContainer = $GameOver
@onready var over_lbl: Label = $GameOver/VBoxContainer/OverLbl


func _ready() -> void:
	get_tree().paused = false
	exit_label.hide()
	game_over.hide()
	_no_of_pills = get_tree().get_node_count_in_group("pills")
	SignalHub.pill_collected.connect(on_collected)
	SignalHub.game_over.connect(on_game_over)
	
	update_labels()


func _process(delta: float) -> void:
	if _game_over: return
	_time += delta
	timer_label.text = "%.0f s" % _time
	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload"):
		get_tree().reload_current_scene()
	

func update_labels() -> void:
	score_label.text = "%d / %d" % [ _colleted_pills, _no_of_pills ]
	

func on_collected() -> void:
	_colleted_pills += 1
	update_labels()
	
	if _colleted_pills == _no_of_pills:
		SignalHub.emit_show_exit()
		exit_label.show()
		

func on_game_over() -> void:
	game_over.show()
	over_lbl.text = "Time Spent: %.0fs" % _time
	get_tree().paused = true
	_game_over = true
