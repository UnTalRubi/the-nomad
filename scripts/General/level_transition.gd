@tool
class_name LevelTransition extends Area2D

enum SIDE {TOP, BOTTOM, LEFT, RIGHT}

@export_file("*.tscn") var level

@export var target_transition_area: String = "LevelTransition"

@export var center_position: bool = false

@export_category("Collision Area Settings")
@export_range(1, 12, 1, "or_greater") var size: int = 2:
	set(_value):
		size = _value
		_UpdateArea()

@export var side: SIDE = SIDE.LEFT:
	set(_value):
		side = _value
		_UpdateArea()
		
@export var snap_to_grid: bool = false: 
	set(_value):
		_SnapToGrid()

@onready var collision_shape: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	_UpdateArea()
	
	if Engine.is_editor_hint():
		return
	
	monitoring = false
	
	_PlacePlayer()
	
	await LevelManager.LevelLoaded
	
	body_entered.connect(_PlayerEntered)
	
	monitoring = true
	
	pass


func _PlayerEntered(_player: Node2D)-> void:
	LevelManager.LoadNewLevel(level, target_transition_area, GetOffset())
	
	pass


func _PlacePlayer() -> void:
	if name != LevelManager.target_transition:
		return
	
	PlayerManager.SetPlayerPosition(global_position + LevelManager.position_offset)
	
	pass


func GetOffset() -> Vector2:
	var offset: Vector2 = Vector2.ZERO
	var player_pos = PlayerManager.player.global_position
	
	if side == SIDE.LEFT or side == SIDE.RIGHT:
		if center_position == true:
			offset.y = 0
		else:
			offset.y = player_pos.y - global_position.y
		offset.x = 16
		if side == SIDE.LEFT:
			offset.x *= -1
	else:
		if center_position == true:
			offset.x = 0
		else:
			offset.x = player_pos.x - global_position.x
		offset.y = 16
		if side == SIDE.TOP:
			offset.y *= -1
	
	return offset


func _UpdateArea() -> void:
	var new_rect: Vector2 = Vector2(32, 32)
	var new_position: Vector2 = Vector2.ZERO
	
	if side == SIDE.TOP:
		new_rect.x *= size
		new_position.y -= 16
	elif  side == SIDE.BOTTOM:
		new_rect.x *= size
		new_position.y += 16
	elif  side == SIDE.LEFT:
		new_rect.y *= size
		new_position.x -= 16
	elif  side == SIDE.RIGHT:
		new_rect.y *= size
		new_position.x += 16
	
	if collision_shape == null:
		collision_shape = get_node("CollisionShape2D")
	
	collision_shape.shape.size = new_rect
	collision_shape.position = new_position


func _SnapToGrid() -> void:
	position.x = round(position.x / 16) * 16
	position.y = round(position.y / 16) * 16
