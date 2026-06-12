class_name Enemy extends CharacterBody2D

const DIR_4 = [Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]
var cardinal_direction: Vector2 = Vector2.DOWN
var direction: Vector2 = Vector2.ZERO
var player: Player
var invulnerable: bool = false

@export var hp: int = 3

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hit_box: HitBox = $HitBox
@onready var state_machine: EnemyStateMachine = $EnemyStateMachine
@onready var is_destroyed: PersistenceHandler = $isDestroyed

signal DirectionChanged(new_direction: Vector2)
signal EnemyDamaged(hurt_box: HurtBox)
signal EnemyDestroyed(hurt_box: HurtBox)


func _ready() -> void:
	state_machine.Initialize(self)
	
	player = PlayerManager.player
	
	hit_box.Damaged.connect(_TakeDamage)
	
	is_destroyed.DataLoaded.connect(SetEnemyState)
	SetEnemyState()
	
	pass


func SetEnemyState() -> void:
	if is_destroyed.value:
		queue_free()
	
	pass


func _process(_delta: float) -> void:
	
	pass


func _physics_process(_delta: float) -> void:
	move_and_slide()
	
	pass


func SetDirection(new_direction: Vector2) -> bool:
	direction = new_direction
	
	if direction == Vector2.ZERO:
		return false
	
	var direction_id: int = int( round( (direction + cardinal_direction * 0.1).angle() / TAU * DIR_4.size() ) )
	var new_dir = DIR_4[direction_id]
	
	if new_dir == cardinal_direction:
		return false
	
	cardinal_direction = new_dir
	
	DirectionChanged.emit(new_dir)
	
	sprite.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	
	return true


func UpdateAnimation(state: String) -> void:
	animation_player.play(state + "_" + AnimDirection())
	
	pass


func AnimDirection() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif cardinal_direction == Vector2.UP:
		return "up"
	else: 
		return "side"


func _TakeDamage(hurt_box: HurtBox) -> void:
	if invulnerable == true:
		return
	
	hp -= hurt_box.damage
	
	PlayerManager.ShakeCamera(1)
	
	if hp > 0:
		EnemyDamaged.emit(hurt_box)
	else:
		EnemyDestroyed.emit(hurt_box)
		is_destroyed.SetValue()
	
	pass
