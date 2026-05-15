class_name InventorySlotUI extends Button

var slot_data: SlotData: set = SetSlotData

@onready var texture_rect: TextureRect = $TextureRect
@onready var label: Label = $Label


func _ready() -> void:
	texture_rect.texture = null
	label.text = ""
	focus_entered.connect(ItemFocused)
	focus_exited.connect(ItemUnfocused)
	pressed.connect(ItemPressed)
	
	pass


func SetSlotData(value: SlotData) -> void:
	slot_data = value
	
	if slot_data == null:
		return
	
	texture_rect.texture = slot_data.item_data.texture
	label.text = str(slot_data.quantity)
	
	pass


func ItemFocused() -> void:
	if slot_data != null:
		if slot_data.item_data != null:
			PauseMenu.UpdateItemDescription(slot_data.item_data.description)
	
	pass


func ItemUnfocused() -> void:
	PauseMenu.UpdateItemDescription("")
	
	pass


func ItemPressed() -> void:
	if slot_data:
		if slot_data.item_data:
			var was_used = slot_data.item_data.use()
			if was_used == false:
				return
			
			slot_data.quantity -= 1
			label.text = str(slot_data.quantity)
