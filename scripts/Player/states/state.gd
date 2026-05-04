class_name State extends Node

# Reference to the player this State belongs to
static var player: Player
static var state_machine: PlayerStateMachine


func _ready() -> void:
	
	pass


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the player enters a state
func Enter() -> void:
	
	pass


# What happens when the player exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(_delta: float) -> State:
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> State:
	
	return null


# What happens with input events in a state
func HandleInput(_event: InputEvent) -> State:
	
	return null
