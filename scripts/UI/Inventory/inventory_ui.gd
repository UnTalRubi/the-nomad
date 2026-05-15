class_name InventoryUI extends Control

const INVENTORY_SLOT = preload("res://scenes/UI/Pause Menu/inventory_slot.tscn")

var focus_index: int = 0

@export var data: InventoryData


func _ready() -> void:
	PauseMenu.Shown.connect(UpdateInventory)
	PauseMenu.Hidden.connect(ClearInventory)
	ClearInventory()
	data.changed.connect(OnInventoryChanged)
	
	pass


func ClearInventory() -> void:
	for c in get_children():
		c.queue_free()
	
	pass


func UpdateInventory(i: int = 0) -> void:
	await get_tree().process_frame
	for s in data.slots:
		var new_slot = INVENTORY_SLOT.instantiate()
		add_child(new_slot)
		new_slot.slot_data = s
		new_slot.focus_entered.connect(ItemFocused)
	
	await get_tree().process_frame
	get_child(i).grab_focus()
	
	pass


func ItemFocused() -> void:
	for i in get_child_count():
		if get_child(i).has_focus():
			focus_index = i
			
			return
		
	pass


func OnInventoryChanged() -> void:
	var i = focus_index
	
	ClearInventory()
	UpdateInventory(i)
	
	pass
