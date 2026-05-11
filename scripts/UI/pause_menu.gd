extends CanvasLayer

@onready var button_save: Button = $VBoxContainer/ButtonSave
@onready var button_load: Button = $VBoxContainer/ButtonLoad

var is_paused: bool = false


func _ready() -> void:
	HidePauseMenu()
	
	button_save.pressed.connect(OnSavePressed)
	button_load.pressed.connect(OnLoadPressed)
	
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if is_paused == false:
			ShowPauseMenu()
		else:
			HidePauseMenu()
		
		get_viewport().set_input_as_handled()
		
		pass


func ShowPauseMenu() -> void:
	get_tree().paused = true
	
	visible = true
	is_paused = true
	button_save.grab_focus()
	
	pass


func HidePauseMenu() -> void:
	get_tree().paused = false
	
	visible = false
	is_paused = false
	
	pass


func OnSavePressed() -> void:
	if is_paused == false: 
		return
	
	SaveManager.SaveGame()
	
	HidePauseMenu()
	
	pass


func OnLoadPressed() -> void:
	if is_paused == false: 
		return
	
	SaveManager.LoadGame()
	
	await LevelManager.LevelLoadStarted
	
	HidePauseMenu()
	
	pass
