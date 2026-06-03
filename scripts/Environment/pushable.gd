class_name Pushable extends RigidBody2D


@export var push_speed: float = 30.0

var force_direction: Vector2 = Vector2.ZERO : set = _SetPush

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


func _physics_process(_delta: float) -> void:
	linear_velocity = force_direction * push_speed
	
	pass


func _SetPush(value: Vector2) -> void:
	force_direction = value
	
	if force_direction == Vector2.ZERO:
		audio_stream_player_2d.stop()
	else:
		audio_stream_player_2d.play()
		
	pass
