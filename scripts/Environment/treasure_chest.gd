@tool
class_name TreasureChest extends Node2D

@export var item_data: ItemData : set = _SetItemData
@export var quantity : int : set = _SetQuantity

var is_open: bool = false

@onready var sprite: Sprite2D = $ItemSprite2D
@onready var label: Label = $ItemSprite2D/Label
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var interact_area: Area2D = $Area2D
@onready var is_open_persistence: PersistenceHandler = $isOpen


func _ready() -> void:
	_UpdateTexture()
	_UpdateLabel()
	
	if Engine.is_editor_hint():
		return
	
	interact_area.area_entered.connect( _OnAreaEntered)
	interact_area.area_exited.connect( _OnAreaExited)
	
	is_open_persistence.DataLoaded.connect(SetChestState)
	SetChestState()
	
	pass


func SetChestState() -> void:
	is_open = is_open_persistence.value
	if is_open:
		animation_player.play("opened")
	else:
		animation_player.play("closed")
	
	pass


func PlayerInteract() -> void:
	if is_open == true:
		return
	
	is_open = true
	is_open_persistence.SetValue()
	
	animation_player.play("open_chest")
	
	if item_data and quantity > 0:
		PlayerManager.INVENTORY_DATA.AddItem(item_data, quantity)
	else:
		push_error("No items in chest:", name)
	
	pass


func _OnAreaEntered(_a: Area2D) -> void:
	PlayerManager.InteractPressed.connect(PlayerInteract)
	
	pass


func _OnAreaExited(_a: Area2D) -> void:
	PlayerManager.InteractPressed.disconnect(PlayerInteract)
	pass



func _SetItemData(value: ItemData) -> void:
	item_data = value
	_UpdateTexture()
	
	pass


func _SetQuantity(value: int) -> void:
	quantity = value
	
	pass


func _UpdateTexture() -> void:
	if item_data and sprite:
		sprite.texture = item_data.texture
	
	pass

func _UpdateLabel() -> void:
	if label:
		if quantity <= 1:
			label.text = ""
		else:
			label.text = "x" + str(quantity)
