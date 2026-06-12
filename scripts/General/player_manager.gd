extends Node

const PLAYER = preload("uid://fxn5m22hau52")
const INVENTORY_DATA: InventoryData = preload("res://scripts/UI/Inventory/player_inventory.tres")

var player: Player
var player_spawned: bool = false

signal CameraShook(shake_duration: float)
signal InteractPressed


func _ready() -> void:
	AddPlayerInstance()
	await get_tree().create_timer(0.2).timeout
	player_spawned = true


func AddPlayerInstance() -> void:
	player = PLAYER.instantiate()
	add_child(player)
	
	pass


func SetHealth(hp: int, max_hp:int) -> void:
	player.max_hp = max_hp
	player.hp = hp
	
	player.UpdateHP(0)
	
	pass


func SetPlayerPosition(_new_pos: Vector2) -> void:
	player.global_position = _new_pos
	
	pass


func SetAsParent(_p: Node2D) -> void:
	if player.get_parent():
		player.get_parent().remove_child(player)
	
	_p.add_child(player)
	
	pass


func UnparentPlayer(_p: Node2D) -> void:
	_p.remove_child(player)
	
	pass


func ShakeCamera(shake_duration: float = 1) -> void:
	CameraShook.emit(shake_duration)
	
	pass
