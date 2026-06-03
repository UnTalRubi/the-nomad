class_name LevelTileMap extends TileMapLayer

@export var tilesize: float = 32


func _ready() -> void:
	LevelManager.ChangeTileMapBouns(getTileMapBounds())
	pass


func getTileMapBounds() -> Array[Vector2]:
	var bounds: Array[Vector2] = []
	
	bounds.append(
		Vector2(get_used_rect().position * tilesize) + position
	)
	
	bounds.append(
		Vector2(get_used_rect().end * tilesize) + position
	)
	
	return bounds
