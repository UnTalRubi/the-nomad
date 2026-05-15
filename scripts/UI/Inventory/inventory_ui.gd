class_name InventoryUI extends Control

const INVENTORY_SLOT = preload("res://scenes/UI/Pause Menu/inventory_slot.tscn")

@export var data: InventoryData


func _ready() -> void:
	PauseMenu.Shown.connect(UpdateInventory)
	PauseMenu.Hidden.connect(ClearInventory)
	ClearInventory()
	
	pass


func ClearInventory() -> void:
	for c in get_children():
		c.queue_free()
	
	pass


func UpdateInventory() -> void:
	for s in data.slots:
		var new_slot = INVENTORY_SLOT.instantiate()
		add_child(new_slot)
		new_slot.slot_data = s
	
	get_child(0).grab_focus()
	
	pass
