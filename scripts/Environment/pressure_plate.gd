class_name PressurePlate extends Node2D


signal Pressed
signal NoPressed

var collisions: int = 0
var is_pressed: bool = false
var offset: Rect2

@onready var area_2d: Area2D = $Area2D
@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@export var audio_activate: AudioStream = preload("res://assets/Audio/Environment/lever-01.wav")
@export var audio_deactivate: AudioStream = preload("res://assets/Audio/Environment/lever-02.wav")


func _ready() -> void:
	area_2d.body_entered.connect(_OnBodyEntered)
	area_2d.body_exited.connect(_OnBodyExited)
	offset = sprite_2d.region_rect


func _OnBodyEntered(b: Node2D) -> void:
	collisions += 1
	
	CheckActivated()
	
	pass


func _OnBodyExited(b: Node2D) -> void:
	collisions -= 1
	
	CheckActivated()
	
	pass


func CheckActivated() -> void:
	if collisions > 0 and is_pressed == false:
		is_pressed = true
		
		sprite_2d.region_rect.position.x = offset.position.x + 16
		
		PlayAudio(audio_activate)
		
		Pressed.emit()
	elif collisions <= 0 and is_pressed == true:
		is_pressed = false
		
		sprite_2d.region_rect.position.x = offset.position.x
		
		PlayAudio(audio_deactivate)
		
		NoPressed.emit()
	
	pass


func PlayAudio(_stream: AudioStream) -> void:
	audio.stream = _stream
	audio.play()
	
	pass
