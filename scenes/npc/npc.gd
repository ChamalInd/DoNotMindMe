extends Area2D

enum EnemyState { Patrolling, Searching, Chasing }

const SPEEDS: Dictionary[EnemyState, float] = {
		EnemyState.Patrolling: 60.0,
		EnemyState.Searching: 80.0,
		EnemyState.Chasing: 90.0
}

const FOV_ANGLES: Dictionary[EnemyState, float] = {
		EnemyState.Patrolling: 60.0,
		EnemyState.Searching: 90.0,
		EnemyState.Chasing: 120.0
}

@export var patrol_points: Node2D
@export var bullet_scene: PackedScene

@onready var player_detect: RayCast2D = $PlayerDetect
@onready var nav_agent: NavigationAgent2D = $NavAgent
@onready var gasp_sound: AudioStreamPlayer2D = $GaspSound
@onready var shoot_sound: AudioStreamPlayer2D = $ShootSound
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var shooter_timer: Timer = $ShooterTimer


var _patrol_points: Array[Vector2] = []
var _current_state: EnemyState = EnemyState.Patrolling
var _patrol_index: int = -1
var _player_ref: Player
var _reverse: bool = false

func _ready() -> void:
	for item in patrol_points.get_children():
		if item is Marker2D:
			_patrol_points.append(item.global_position)
			
	if _patrol_points.size() < 2: 
		queue_free()
		return
	
	_player_ref = get_tree().get_first_node_in_group("player")
	if !_player_ref:
		queue_free()
		return


#func _unhandled_input(event: InputEvent) -> void:
#	if event.is_action_pressed("set_target"):
#		nav_agent.target_position = get_global_mouse_position()
		
		
func _physics_process(delta: float) -> void:
	detect_player()
	process_behaviour()
	update_movement(delta)
	update_raycast()


func update_raycast() -> void:
	player_detect.look_at(_player_ref.global_position)
	

func update_movement(delta: float) -> void:
	if nav_agent.is_navigation_finished(): return
	
	var npp: Vector2 = nav_agent.get_next_path_position()
	var dir: Vector2 = global_position.direction_to(npp)
	position += dir * SPEEDS[_current_state] * delta
	rotation = dir.angle()
		
		
func navigate_to_patrol_point() -> void:
	if _patrol_index == _patrol_points.size():
		_reverse = true
		_patrol_index -= 1
	elif _patrol_index == -1: 
		_reverse = false
		_patrol_index += 1
	
	nav_agent.target_position = _patrol_points[_patrol_index]
	
	if _reverse: _patrol_index -= 1
	else: _patrol_index += 1
	

func detect_player() -> void:
	if can_see_player():
		change_state(EnemyState.Chasing)
	elif _current_state == EnemyState.Chasing:
		change_state(EnemyState.Searching)


func process_patroling() -> void:
	if not nav_agent.is_navigation_finished(): return
	
	navigate_to_patrol_point()


func process_searching() -> void:
	if nav_agent.is_navigation_finished(): 
		change_state(EnemyState.Patrolling)
		
		
func process_chasing() -> void:
	nav_agent.target_position = _player_ref.global_position


func process_behaviour() -> void:
	match _current_state:
		EnemyState.Patrolling:
			process_patroling()
		EnemyState.Searching:
			process_searching()
		EnemyState.Chasing:
			process_chasing()


func can_see_player() -> bool:
	return player_detect.get_collider() is Player and abs(fov_angle()) < FOV_ANGLES[_current_state]


func fov_angle() -> float:
	var dir: Vector2 = global_position.direction_to(_player_ref.global_position)
	var atp: float = transform.x.angle_to(dir)
	
	return rad_to_deg(atp)
	

func change_state(new_state: EnemyState) -> void:
	if new_state == _current_state: return
	
	_current_state = new_state
	match _current_state:
		EnemyState.Chasing:
			gasp_sound.play()
			animation_player.play("chasing")
		EnemyState.Searching:
			animation_player.play("searching")
		EnemyState.Patrolling:
			animation_player.play("RESET")


func shoot() -> void:
	if _current_state != EnemyState.Chasing: return
	shoot_sound.play()
	var bullet: Bullet = bullet_scene.instantiate()
	bullet.global_position = global_position
	bullet.setup_bullet(global_position.direction_to(_player_ref.global_position))
	get_tree().current_scene.add_child.call_deferred(bullet)


func _on_shooter_timer_timeout() -> void:
	shooter_timer.wait_time = randf_range(1.5, 3.0)
	shoot()


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		SignalHub.emit_game_over()
