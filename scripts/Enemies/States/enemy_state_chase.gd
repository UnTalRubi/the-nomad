class_name EnemyStateChase extends EnemyState

const PATHFINDER: PackedScene = preload("res://scenes/Entities/Enemies/pathfinder.tscn")

var _timer: float = 0.0
var _direction: Vector2
var _can_see_player: bool = false
var pathfinder: Pathfinder

@export var anim_name: String = "chase"
@export var chase_speed: float = 70.0
@export var turn_rate: float = 0.25

@export_category("AI")
@export var vision_area: VisionArea
@export var attack_area: HurtBox
@export var state_aggro_duration: float = 2.5
@export var next_state: EnemyState


# What happens when this state is initialized
func Init() -> void:
	if vision_area:
		vision_area.PlayerEntered.connect(_OnPlayerEnter)
		vision_area.PlayerExited.connect(_OnPlayerExit)
		
	pass


# What happens when the enemy enters a state
func Enter() -> void:
	pathfinder = PATHFINDER.instantiate() as Pathfinder
	enemy.add_child(pathfinder)
	
	_timer = state_aggro_duration
	
	enemy.UpdateAnimation(anim_name)
	
	if attack_area:
		attack_area.monitoring = true
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	pathfinder.queue_free()
	
	if attack_area:
		attack_area.monitoring = false
	
	_can_see_player = false
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> EnemyState:
	if PlayerManager.player.hp <= 0:
		return next_state
	
	_direction = lerp(_direction, pathfinder.move_dir, turn_rate)
	enemy.velocity = _direction * chase_speed
	
	if enemy.SetDirection(_direction):
		enemy.UpdateAnimation(anim_name)
	
	if _can_see_player == false:
		_timer -= delta
		if _timer < 0:
			return next_state
	else:
		_timer = state_aggro_duration
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null


func _OnPlayerEnter() -> void:
	_can_see_player = true
	
	if state_machine.current_state is EnemyStateStun:
		return
	
	state_machine.ChangeState(self)
	
	pass

func _OnPlayerExit() -> void:
	_can_see_player = false
	
	pass
