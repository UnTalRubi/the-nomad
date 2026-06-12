class_name Gate extends Node2D

@export var start_open = false
var is_open = false

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	
	if start_open:
		OpenGate()
	
	pass


func OpenGate() -> void:
	if is_open == false:
		animation_player.play("opening")
	
	is_open = true
	
	pass


func CloseGate() -> void:
	if is_open == true:
		animation_player.play("closing")
	
	is_open = false
	
	pass
