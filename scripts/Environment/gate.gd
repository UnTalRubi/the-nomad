class_name Gate extends Node2D


var is_open = false

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready() -> void:
	
	pass


func OpenGate() -> void:
	animation_player.play("opening")
	pass


func CloseGate() -> void:
	animation_player.play("closing")
	pass
