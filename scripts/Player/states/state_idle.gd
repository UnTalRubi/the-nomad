class_name StateIdle extends State

@onready var walk: State = $"../Walk"
@onready var attack: State = $"../Attack"


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the player enters a state
func Enter() -> void:
	player.UpdateAnimation("idle")
	
	pass


# What happens when the player exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(_delta: float) -> State:
	if player.direction != Vector2.ZERO:
		return walk
	
	player.velocity = Vector2.ZERO
	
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
