extends CanvasLayer

@export var button_focus_sfx: AudioStream = preload("res://assets/Audio/UI/menu_focus.wav")
@export var button_press_sfx: AudioStream = preload("res://assets/Audio/UI/menu_select.wav")

@onready var game_over: Control = $Control/GameOver
@onready var button_continue: Button = $Control/GameOver/VBoxContainer/ButtonContinue
@onready var button_menu: Button = $Control/GameOver/VBoxContainer/ButtonMenu
@onready var animation_player: AnimationPlayer = $Control/GameOver/AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var hearts: Array[PlayerHeart] = []

const TITLE_SCREEN: String = "res://scenes/Levels/title_screen.tscn"


func _ready() -> void:
	for child in $Control/HFlowContainer.get_children():
		if child is PlayerHeart:
			hearts.append(child)
			child.visible = false
	
	HideGameOver()
	
	button_continue.focus_entered.connect(PlayAudio.bind(button_focus_sfx))
	button_continue.pressed.connect(LoadGame)
	button_menu.focus_entered.connect(PlayAudio.bind(button_focus_sfx))
	button_menu.pressed.connect(TitleScreen)
	
	LevelManager.LevelLoadStarted.connect(HideGameOver)
	
	pass 


func UpdateHP(_hp: int, _max_hp: int) -> void:
	UpdateMaxHP(_max_hp)
	
	for i in _max_hp:
		UpdateHeart(i, _hp)
	
	pass


func UpdateHeart(_index: int, _hp: int) -> void:
	var _value: int = clampi(_hp - _index * 2, 0, 2)
	
	hearts[_index].value = _value
	
	pass


func UpdateMaxHP(_max_hp: int) -> void:
	var _heart_count: int = roundi(_max_hp * 0.5)
	
	for i in hearts.size():
		if i < _heart_count:
			hearts[i].visible = true
		else:
			hearts[i].visible = false
	
	pass


func HideGameOver() -> void:
	game_over.visible = false
	game_over.mouse_filter = Control.MOUSE_FILTER_IGNORE
	game_over.modulate = Color(1,1,1,0)
	
	pass


func ShowGameOver() -> void:
	game_over.visible = true
	game_over.mouse_filter = Control.MOUSE_FILTER_STOP
	
	var can_continue: bool = SaveManager.GetSaveFile() != null
	button_continue.visible = can_continue
	
	animation_player.play("show_game_over")
	
	await animation_player.animation_finished
	
	if can_continue == true:
		button_continue.grab_focus()
	else:
		button_menu.grab_focus()
	
	pass


func PlayAudio(_a: AudioStream) -> void:
	audio_stream_player.stream = _a
	audio_stream_player.play()
	
	pass


func LoadGame() -> void:
	PlayAudio(button_press_sfx)
	
	await FadeToBlack()
	
	SaveManager.LoadGame()
	
	pass


func TitleScreen() -> void:
	PlayAudio(button_press_sfx)
	
	await FadeToBlack()
	
	LevelManager.LoadNewLevel(TITLE_SCREEN, "", Vector2.ZERO)
	
	pass


func FadeToBlack() -> bool:
	animation_player.play("fade_to_black")
	
	await animation_player.animation_finished
	
	PlayerManager.player.RevivePlayer()
	
	return true
