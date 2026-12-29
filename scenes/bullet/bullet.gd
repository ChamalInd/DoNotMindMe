class_name Bullet
extends Area2D


var _velocity: Vector2 = Vector2.ZERO
var _speed: float = 200.0


func _physics_process(delta: float) -> void:
	position += _velocity * delta
	

func setup_bullet(target: Vector2) -> void:
	_velocity = target * _speed
	rotation = _velocity.angle()


func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body is Player:
		SignalHub.emit_game_over()
