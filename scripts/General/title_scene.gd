extends Node2D


const START_LEVEL: String = "res://scenes/Levels/Area1/01_down.tscn"

@export var music: AudioStream
@export var button_focus_sfx: AudioStream
@export var button_press_sfx: AudioStream

@onready var button_new_game: Button = $CanvasLayer/Control/ButtonNewGame
@onready var button_continue: Button = $CanvasLayer/Control/ButtonContinue
@onready var button_exit: Button = $CanvasLayer/Control/ButtonExit

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _ready() -> void:
	get_tree().paused = true
	PlayerManager.player.visible = false
	
	PlayerHud.visible = false
	PauseMenu.process_mode = Node.PROCESS_MODE_DISABLED
	
	if SaveManager.GetSaveFile() == null:
		button_continue.disabled = true
	
	SetupTitleScreen()
	
	LevelManager.LevelLoadStarted.connect(ExitTitleScreen)
	
	pass


func SetupTitleScreen() -> void:
	AudioManager.PlayMusic(music)
	
	button_new_game.pressed.connect(StartGame)
	button_continue.pressed.connect(ContinueGame)
	button_exit.pressed.connect(ExitGame)
	
	button_new_game.grab_focus()
	
	button_new_game.focus_entered.connect(PlayAudio.bind(button_focus_sfx))
	button_continue.focus_entered.connect(PlayAudio.bind(button_focus_sfx))
	button_exit.focus_entered.connect(PlayAudio.bind(button_focus_sfx))
	
	pass


func StartGame() -> void:
	PlayAudio(button_press_sfx)
	
	LevelManager.LoadNewLevel(START_LEVEL, "", Vector2.ZERO)
	
	pass


func ContinueGame() -> void:
	PlayAudio(button_press_sfx)
	
	SaveManager.LoadGame()
	
	pass

func ExitGame() -> void:
	PlayAudio(button_press_sfx)
	
	get_tree().quit()
	pass


func ExitTitleScreen() -> void:
	PlayerManager.player.visible = true
	
	PlayerHud.visible = true
	PauseMenu.process_mode = Node.PROCESS_MODE_ALWAYS
	
	self.queue_free()
	
	pass


func PlayAudio(_a: AudioStream) -> void:
	audio_stream_player.stream = _a
	audio_stream_player.play()
	
	pass
