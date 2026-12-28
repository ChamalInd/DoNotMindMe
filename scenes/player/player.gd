class_name Player
extends CharacterBody2D

@export var speed: float = 120.0


func _physics_process(_delta: float) -> void:
	var dir: Vector2 = Input.get_vector("left", "right", "up", "down")
		
	velocity = dir.normalized() * speed
	if velocity != Vector2.ZERO: rotation = velocity.angle()
	move_and_slide()
	
