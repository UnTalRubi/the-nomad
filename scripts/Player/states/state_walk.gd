class_name StateWalk extends State

@export var move_speed: float = 100.0

@onready var idle: State = $"../Idle"
@onready var attack: State = $"../Attack"


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the player enters a state
func Enter() -> void:
	player.UpdateAnimation("walk")
	
	pass


# What happens when the player exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(_delta: float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	
	player.velocity = player.direction * move_speed
	
	if player.SetDirection():
		player.UpdateAnimation("walk")
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> State:
	
	return null


# What happens with input events in a state
func HandleInput(event: InputEvent) -> State:
	if event.is_action_pressed("attack"):
		return attack
	
	if event.is_action_pressed("interact"):
		PlayerManager.InteractPressed.emit()
	
	return null
