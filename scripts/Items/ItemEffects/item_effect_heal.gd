class_name ItemEffectHeal extends ItemEffect

@export var heal_amount: int = 1
@export var audio: AudioStream


func use() -> void:
	PlayerManager.player.UpdateHP(heal_amount)
	PauseMenu.PlayAudio(audio)
	
	pass
