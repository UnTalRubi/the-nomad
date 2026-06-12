extends PointLight2D

@export var max_energy: float = 1

func _ready() -> void:
	Flicker()
	
	pass


func Flicker() -> void:
	energy = randf() * 0.1 + max_energy
	
	scale = Vector2(1, 1) * energy
	
	await get_tree().create_timer(0.1).timeout
	
	Flicker()
	
	pass
