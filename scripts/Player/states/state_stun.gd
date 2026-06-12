class_name StateStun extends State

@export var knockback_speed: float = 400.0
@export var decelerate_speed: float = 10.0
@export var invulnerable_duration: float = 1.0

var hurt_box: HurtBox
var direction: Vector2
var next_state: State = null

@onready var idle: State = $"../Idle"
@onready var death: StateDeath = $"../Death"


# What happens when this state is initialized
func Init() -> void:
	player.PlayerDamaged.connect(_PlayerDamaged)
	
	pass


# What happens when the player enters a state
func Enter() -> void:
	player.animation_player.animation_finished.connect(_AnimationFinished)
	
	direction = player.global_position.direction_to(hurt_box.global_position)
	player.velocity = direction * -knockback_speed
	player.SetDirection()
	
	player.UpdateAnimation("stun")
	
	player.MakeInvulnerable(invulnerable_duration)
	player.effect_animation_player.play("damaged")
	
	PlayerManager.ShakeCamera(min(hurt_box.damage, 1.5))
	
	pass


# What happens when the player exits a state
func Exit() -> void:
	next_state = null
	player.animation_player.animation_finished.disconnect(_AnimationFinished)
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> State:
	player.velocity -= player.velocity * decelerate_speed * delta
	
	return next_state


# What happens during the _physics_process in a state
func Physics(_delta: float) -> State:
	
	return null


# What happens with input events in a state
func HandleInput(_event: InputEvent) -> State:
	
	return null


func _PlayerDamaged(_hurt_box: HurtBox) -> void:
	hurt_box = _hurt_box
	
	if state_machine.current_state != death:
		state_machine.ChangeState(self)
	
	pass


func _AnimationFinished(_a: String) -> void:
	next_state = idle
	
	if player.hp <= 0:
		next_state = death
	pass
