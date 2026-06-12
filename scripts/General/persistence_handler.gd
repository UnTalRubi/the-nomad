class_name PersistenceHandler extends Node

signal DataLoaded

var value : bool = false


func _ready() -> void:
	GetValue()
	
	pass


func SetValue() -> void:
	SaveManager.AddPersistentValue(_GetName())
	
	pass


func GetValue() -> void:
	value = SaveManager.CheckPersistentValue(_GetName())
	
	DataLoaded.emit()
	pass


func _GetName() -> String:
	return get_tree().current_scene.scene_file_path + "/" + get_parent().name + "/" + name
