class_name VisionArea extends Area2D

signal PlayerEntered
signal PlayerExited


func _ready() -> void:
	body_entered.connect(_OnBodyEnter)
	body_exited.connect(_OnBodyExit)
	
	var p = get_parent()
	if p is Enemy:
		p.DirectionChanged.connect(_OnDirectionChanged)
	
	pass


func _OnBodyEnter(_b: Node2D) -> void:
	if _b is Player:
		PlayerEntered.emit()
	
	pass


func _OnBodyExit(_b: Node2D) -> void:
	if _b is Player:
		PlayerExited.emit()
	
	pass


func _OnDirectionChanged(new_direction: Vector2) -> void:
	match new_direction:
		Vector2.DOWN:
			rotation_degrees = 0
		Vector2.UP:
			rotation_degrees = 180
		Vector2.LEFT:
			rotation_degrees = 90
		Vector2.RIGHT:
			rotation_degrees = -90
		_:
			rotation_degrees = 0
	
	pass
