class_name PushArea extends Area2D


func _ready() -> void:
	body_entered.connect(_OnBodyEntered)
	body_exited.connect(_OnBodyExited)
	
	pass


func _OnBodyEntered(b: Node2D) -> void:
	if b is Pushable:
		b.force_direction = PlayerManager.player.direction
	
	pass


func _OnBodyExited(b: Node2D) -> void:
	if b is Pushable:
		b.force_direction = Vector2.ZERO
	
	pass
