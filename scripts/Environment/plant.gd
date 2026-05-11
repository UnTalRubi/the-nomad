class_name Plant extends Node2D


func _ready() -> void:
	$HitBox.Damaged.connect(TakeDamage)
	
	pass


func TakeDamage(_hurt_box: HurtBox) -> void:
	queue_free()
	
	pass
