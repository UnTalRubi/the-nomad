class_name EnemyStateIdle extends EnemyState

var _timer: float = 0.0

@export var anim_name: String = "idle"

@export_category("AI")
@export var state_duration_min: float = 0.5
@export var state_duration_max: float = 1.5
@export var next_state: EnemyState


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the enemy enters a state
func Enter() -> void:
	enemy.velocity = Vector2.ZERO
	_timer = randf_range(state_duration_min, state_duration_max)
	enemy.UpdateAnimation(anim_name)
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> EnemyState:
	_timer -= delta
	if _timer <= 0:
		return next_state
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null
