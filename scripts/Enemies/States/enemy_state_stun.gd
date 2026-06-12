class_name EnemyStateStun extends EnemyState

var _damage_position: Vector2
var _direction: Vector2
var _animation_finished: bool = false

@export var anim_name: String = "stun"
@export var knockback_speed: float = 400.0
@export var decelerate_speed: float = 10.0

@export_category("AI")
@export var next_state: EnemyState


# What happens when this state is initialized
func Init() -> void:
	enemy.EnemyDamaged.connect(_OnEnemyDamaged)
	
	pass


# What happens when the enemy enters a state
func Enter() -> void:
	enemy.invulnerable = true
	_animation_finished = false
	
	_direction = enemy.global_position.direction_to(_damage_position)
	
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


func _OnEnemyDamaged(hurt_box: HurtBox) -> void:
	_damage_position = hurt_box.global_position
	state_machine.ChangeState(self)
	
	pass


func _OnAnimationFinished(_a: String) -> void:
	_animation_finished = true
	
	pass
