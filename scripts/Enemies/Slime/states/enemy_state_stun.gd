class_name EnemyStateStun extends EnemyState

var _direction: Vector2
var _animation_finished: bool = false

@export var anim_name: String = "stun"
@export var knockback_speed: float = 200.0
@export var decelerate_speed: float = 10.0

@export_category("AI")
@export var next_state: EnemyState


func init() -> void:
	enemy.EnemyDamaged.connect(_OnEnemyDamaged)
	
	pass

# What happens when the enemy enters a state
func Enter() -> void:
	enemy.invulnerable = true
	_animation_finished = false
	
	_direction = enemy.global_position.direction_to(enemy.player.global_position)
	
	enemy.SetDirection(_direction)
	enemy.velocity = _direction * -knockback_speed
	
	enemy.UpdateAnimation(anim_name)
	enemy.animation_player.animation_finished.connect(_OnAnimationFinished)
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	enemy.invulnerable = false
	enemy.animation_player.animation_finished.disconnect(_OnAnimationFinished)
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> EnemyState:
	if _animation_finished == true:
		return next_state
	
	enemy.velocity -= enemy.velocity * decelerate_speed * delta
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null


func _OnEnemyDamaged() -> void:
	state_machine.ChangeState(self)
	
	pass


func _OnAnimationFinished(_a: String) -> void:
	_animation_finished = true
	
	pass
