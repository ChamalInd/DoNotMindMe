extends Area2D


func _ready() -> void:
	hide()
	monitoring = false
	SignalHub.show_exit.connect(on_show_exit)


func _on_body_entered(_body: Node2D) -> void:
	SignalHub.emit_game_over()
	

func on_show_exit() -> void:
	set_monitoring.call_deferred(true)
	show()
