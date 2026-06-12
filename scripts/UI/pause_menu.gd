extends CanvasLayer

signal Shown
signal Hidden

@onready var button_save: Button = $Control/HBoxContainer/ButtonSave
@onready var button_load: Button = $Control/HBoxContainer/ButtonLoad
@onready var item_description: Label = $Control/ItemDescription
@onready var audio_stream_player: AudioStreamPlayer = $Control/AudioStreamPlayer

var is_paused: bool = false


func _ready() -> void:
	HidePauseMenu()
	
	button_save.pressed.connect(OnSavePressed)
	button_load.pressed.connect(OnLoadPressed)
	
	pass


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if is_paused == false && PlayerManager.player.hp > 0:
			ShowPauseMenu()
		else:
			HidePauseMenu()
		
		get_viewport().set_input_as_handled()
		
		pass


func ShowPauseMenu() -> void:
	get_tree().paused = true
	
	visible = true
	is_paused = true
	Shown.emit()
	
	pass


func HidePauseMenu() -> void:
	get_tree().paused = false
	
	visible = false
	is_paused = false
	Hidden.emit()
	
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


func UpdateItemDescription(new_text: String) -> void:
	item_description.text = new_text
	
	pass


func PlayAudio( audio: AudioStream) -> void:
	audio_stream_player.stream = audio
	audio_stream_player.play()
	
	pass
