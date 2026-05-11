class_name Level extends Node2D


func _ready() -> void:
	self.y_sort_enabled = true
	PlayerManager.SetAsParent(self)
	LevelManager.LevelLoadStarted.connect(_FreeLevel)
	
	pass


func _FreeLevel() -> void:
	PlayerManager.UnparentPlayer(self)
	
	queue_free()
	
	pass
