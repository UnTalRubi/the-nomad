class_name EnemyStateWander extends EnemyState

var _timer: float = 0.0
var _direction: Vector2

@export var anim_name: String = "walk"
@export var walk_speed: float = 30.0

@export_category("AI")
@export var state_animation_duration: float = 0.5
@export var state_cycles_min: int = 1
@export var state_cycles_max: int = 3
@export var next_state: EnemyState


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the enemy enters a state
func Enter() -> void:
	_timer = randi_range(state_cycles_min, state_cycles_max) * state_animation_duration
	var rand = randi_range(0, 3)
	_direction = enemy.DIR_4[rand]
	
	enemy.velocity = _direction * walk_speed
	
	enemy.SetDirection(_direction)
	enemy.UpdateAnimation(anim_name)
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> EnemyState:
	_timer -= delta
	if _timer < 0:
		return next_state
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null
