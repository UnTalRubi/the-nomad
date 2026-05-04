class_name PlayerHeart extends Control

var value: int = 2:
	set(_value):
		value = _value
		UpdateSprite()

@onready var sprite = $Sprite2D


func UpdateSprite() -> void:
	sprite.frame = value
	
	pass
