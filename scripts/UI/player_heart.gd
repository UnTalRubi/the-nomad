class_name PlayerHeart extends Control

@export var start_frame: int = 4

var value: int = 4:
	set(_value):
		value = _value + start_frame
		UpdateSprite()

@onready var sprite = $Sprite2D


func UpdateSprite() -> void:
	sprite.frame = value
	
	pass
