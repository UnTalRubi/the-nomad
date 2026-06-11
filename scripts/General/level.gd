class_name Level extends Node2D

@export var music: AudioStream


func _ready() -> void:
	self.y_sort_enabled = true
	PlayerManager.SetAsParent(self)
	LevelManager.LevelLoadStarted.connect(_FreeLevel)
	AudioManager.PlayMusic(music)
	
	pass


func _FreeLevel() -> void:
	PlayerManager.UnparentPlayer(self)
	
	queue_free()
	
	pass
