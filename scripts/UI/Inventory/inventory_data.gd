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
