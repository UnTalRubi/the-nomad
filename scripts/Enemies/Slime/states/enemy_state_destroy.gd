class_name EnemyStateDestroy extends EnemyState

var _direction: Vector2

@export var anim_name: String = "destroy"
@export var knockback_speed: float = 200.0
@export var decelerate_speed: float = 10.0

@export_category("AI")


func init() -> void:
	enemy.EnemyDestroyed.connect(_OnEnemyDestroyed)
	
	pass

# What happens when the enemy enters a state
func Enter() -> void:
	enemy.invulnerable = true
	
	_direction = enemy.global_position.direction_to(enemy.player.global_position)
	
	enemy.SetDirection(_direction)
	enemy.velocity = _direction * -knockback_speed
	
	enemy.UpdateAnimation(anim_name)
	enemy.animation_player.animation_finished.connect(_OnAnimationFinished)
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> EnemyState:
	enemy.velocity -= enemy.velocity * decelerate_speed * delta
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null


func _OnEnemyDestroyed() -> void:
	state_machine.ChangeState(self)
	
	pass


func _OnAnimationFinished(_a: String) -> void:
	enemy.queue_free()
	
	pass
