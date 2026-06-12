class_name Plant extends Node2D

@onready var destroy_effect: Sprite2D = $DestroyEffect
@onready var animation_player: AnimationPlayer = $DestroyEffect/AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


func _ready() -> void:
	$HitBox.Damaged.connect(TakeDamage)
	
	pass


func TakeDamage(_hurt_box: HurtBox) -> void:
	destroy_effect.visible = true
	
	audio_stream_player.play(0)
	
	animation_player.play("destroy")
	
	await animation_player.animation_finished
	
	queue_free()
	
	pass
