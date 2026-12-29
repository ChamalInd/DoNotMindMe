extends Area2D


@onready var collect_sound: AudioStreamPlayer2D = $CollectSound


func _on_body_entered(body: Node2D) -> void:
	if body is not Player: return
	collect_sound.play()
	hide()
	SignalHub.emit_pill_collected()


func _on_collect_sound_finished() -> void:
	queue_free()
