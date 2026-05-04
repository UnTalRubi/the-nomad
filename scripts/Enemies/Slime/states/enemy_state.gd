class_name EnemyState extends Node

# Reference to the enemy this State belongs to
var enemy: Enemy
var state_machine: EnemyStateMachine


# What happens when this state is initialized
func Init() -> void:
	
	pass


# What happens when the enemy enters a state
func Enter() -> void:
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(_delta: float) -> EnemyState:
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null
