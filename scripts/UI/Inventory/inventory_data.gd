class_name InventoryData extends Resource

@export var slots: Array[SlotData]


func _init() -> void:
	ConnectSlots()
	
	pass


func AddItem(item: ItemData, count: int = 1) -> bool:
	for s in slots:
		if s:
			if s.item_data == item:
				s.quantity += count
				
				return true
	
	for i in slots.size():
		if slots[i] == null:
			var new_item = SlotData.new()
			
			new_item.item_data = item
			new_item.quantity = count
			
			slots[i] = new_item
			new_item.changed.connect(SlotChanged)
			
			return true
	
	print ("inventory full")
	return false


func WhipeInventory() -> void:
	var array_size = slots.size()
	
	slots.clear()
	slots.resize(array_size)


func ConnectSlots() -> void:
	for s in slots:
		if s:
			s.changed.connect(SlotChanged)
	
	pass


func SlotChanged() -> void:
	for s in slots:
		if s:
			if s.quantity < 1:
				s.changed.disconnect(SlotChanged)
				var index = slots.find(s)
				slots[index] = null
				emit_changed()
	
	pass


func GetSaveData() -> Array:
	var item_save: Array = []
	for i in slots.size():
		item_save.append(ItemToSave(slots[i]))
	
	return item_save


func ItemToSave(slot: SlotData) -> Dictionary:
	var result = {item = "", quantity = 0}
	if slot != null:
		result.quantity = slot.quantity
		if slot.item_data != null:
			result.item = slot.item_data.resource_path
	
	return result


func ParseSaveData(save_data: Array) -> void:
	var array_size = slots.size()
	
	slots.clear()
	slots.resize(array_size)
	
	for i in save_data.size():
		slots[i] = ItemFromSave(save_data[i])
	
	ConnectSlots()
	pass


func ItemFromSave(save_object: Dictionary) -> SlotData:
	if save_object.item == "":
		return null
	
	var new_slot: SlotData = SlotData.new()
	
	new_slot.item_data = load(save_object.item)
	new_slot.quantity = int(save_object.quantity)
	
	return new_slot
