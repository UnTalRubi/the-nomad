class_name PlayerCamera extends Camera2D

@export_range(0,1, 0.05, "or_greater") var camera_shake: float = 0.5
@export var shake_offset: float = 5.0
@export var shake_decay: float = 1.0

var shake_duration: float = 0.0


func _ready() -> void:
	LevelManager.TileMapBoundsChanged.connect(UpdateLimits)
	UpdateLimits(LevelManager.current_tilemap_bounds)
	
	PlayerManager.CameraShook.connect(AddCameraShake)
	
	pass


func _physics_process(delta: float) -> void:
	if shake_duration > 0:
		shake_duration = max(shake_duration - shake_decay * delta, 0)
		Shake()
	
	pass


func Shake() -> void:
	var ammount: float = pow(shake_duration * camera_shake, 2)
	
	offset = Vector2(randf_range(-1, 1), randf_range(-1, 1)) * shake_offset * ammount
	
	pass


func AddCameraShake(value: float) -> void:
	shake_duration = value
	
	pass




func UpdateLimits(bounds : Array[Vector2]) -> void:
	if bounds == []:
		return
	
	limit_left = int (bounds[0].x)
	limit_top = int (bounds[0].y)
	limit_right = int (bounds[1].x)
	limit_bottom = int (bounds[1].y)
	
	pass
