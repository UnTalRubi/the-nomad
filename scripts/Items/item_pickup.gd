@tool
class_name ItemPickup extends CharacterBody2D

@export var item_data: ItemData: set = _SetItemData

@onready var area_2d: Area2D = $Area2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var is_taken: PersistenceHandler = $isTaken


func _ready() -> void:
	_UpdateTexture()
	if Engine.is_editor_hint():
		return
	
	area_2d.body_entered.connect(_OnBodyEntered)
	
	is_taken.DataLoaded.connect(SetItemState)
	SetItemState()
	
	pass


func SetItemState() -> void:
	if is_taken.value:
		queue_free()
	
	pass


func _physics_process(delta: float) -> void:
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())
	
	velocity -= velocity * delta * 4


func _OnBodyEntered(b) -> void:
	if b is Player:
		if item_data:
			if PlayerManager.INVENTORY_DATA.AddItem(item_data) == true:
				ItemPickedUp()
	
	pass


func ItemPickedUp() -> void:
	area_2d.body_entered.disconnect(_OnBodyEntered)
	audio_stream_player_2d.play()
	
	visible = false
	
	await audio_stream_player_2d.finished
	
	is_taken.SetValue()
	
	queue_free()
	
	pass


func _SetItemData(value: ItemData) -> void:
	item_data = value
	_UpdateTexture()
	
	pass


func _UpdateTexture() -> void:
	if item_data and sprite_2d:
		sprite_2d.texture = item_data.texture
	pass
