extends Node

const SAVE_PATH = "user://"

signal GameLoaded
signal GameSaved

var current_save: Dictionary = {
	scene_path = "",
	player = {
		hp = 1,
		max_hp = 1,
		pos_x = 0,
		pos_y = 0
	},
	items = [],
	persistence = [],
	quests = [],
}


func SaveGame() -> void:
	UpdatePlayerData()
	UpdateScenePath()
	UpdateItemData()
	
	var file := FileAccess.open(SAVE_PATH + "save.sav", FileAccess.WRITE)
	
	var save_json = JSON.stringify(current_save)
	
	file.store_line(save_json)
	
	GameSaved.emit()
	
	pass


func GetSaveFile() -> FileAccess:
	return FileAccess.open(SAVE_PATH + "save.sav", FileAccess.READ)


func LoadGame() -> void:
	var file := GetSaveFile()
	var json := JSON.new()
	
	if file == null:
		return
	
	json.parse(file.get_line())
	
	var save_dict : Dictionary = json.get_data() as Dictionary
	current_save = save_dict
	
	LevelManager.LoadNewLevel(current_save.scene_path, "", Vector2.ZERO)
	
	await LevelManager.LevelLoadStarted
	
	PlayerManager.SetPlayerPosition(Vector2(current_save.player.pos_x, current_save.player.pos_y))
	PlayerManager.SetHealth(current_save.player.hp, current_save.player.max_hp)
	PlayerManager.INVENTORY_DATA.ParseSaveData(current_save.items)
	
	await LevelManager.LevelLoaded
	
	GameLoaded.emit()
	
	pass


func UpdatePlayerData() -> void:
	var p: Player = PlayerManager.player
	
	current_save.player.hp = p.hp
	current_save.player.max_hp = p.max_hp
	current_save.player.pos_x = p.global_position.x
	current_save.player.pos_y = p.global_position.y
	
	pass


func UpdateScenePath() -> void:
	var p: String = ""
	
	for c in get_tree().root.get_children():
		if c is Level:
			p = c.scene_file_path
	
	current_save.scene_path = p
	
	pass


func UpdateItemData() -> void:
	current_save.items = PlayerManager.INVENTORY_DATA.GetSaveData()
	
	pass


func AddPersistentValue(value: String) -> void:
	if CheckPersistentValue(value) == false:
		current_save.persistence.append(value)
	
	pass


func CheckPersistentValue(value: String) -> bool:
	var persistence = current_save.persistence as Array
	
	return persistence.has(value)
