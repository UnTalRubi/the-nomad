class_name StateDeath extends State


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the player enters a state
func Enter() -> void:
	player.animation_player.play("death")
	
	PlayerHud.ShowGameOver()
	
	AudioManager.PlayMusic(null)
	pass


# What happens when the player exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(_delta: float) -> State:
	player.velocity = Vector2.ZERO
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> State:
	
	return null


# What happens with input events in a state
func HandleInput(_event: InputEvent) -> State:
	
	return null
