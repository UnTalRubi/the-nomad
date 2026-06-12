class_name Player extends CharacterBody2D

const DIR_4 = [Vector2.RIGHT, Vector2.DOWN, Vector2.LEFT, Vector2.UP]
var cardinal_direction: Vector2 = Vector2.DOWN
var direction: Vector2 = Vector2.ZERO
var invulnerable: bool = false
var hp: int = 8
var max_hp: int = 8

@onready var player_sprite: Sprite2D = $PlayerSprite
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var effect_animation_player: AnimationPlayer = $EffectAnimationPlayer
@onready var state_machine: PlayerStateMachine = $StateMachine
@onready var hit_box: HitBox = $HitBox

signal DirectionChanged(new_direction: Vector2)
signal PlayerDamaged(hurt_box: HurtBox)


func _ready() -> void:
	PlayerManager.player = self
	state_machine.Initialize(self)
	
	hit_box.Damaged.connect(_TakeDamage)
	UpdateHP(99)
	
	pass


func _process(_delta: float) -> void:
	direction = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("up","down")
	).normalized()
	
	pass


func _physics_process(_delta: float) -> void:
	move_and_slide()
	
	pass


func SetDirection() -> bool:
	if direction == Vector2.ZERO:
		return false
	
	var direction_id: int = int( round( (direction + cardinal_direction * 0.1).angle() / TAU * DIR_4.size() ) )
	var new_dir = DIR_4[direction_id]
	
	if direction.y == 0:
		new_dir = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif  direction.x == 0:
		new_dir = Vector2.UP if direction.y < 0 else  Vector2.DOWN
	
	if new_dir == cardinal_direction:
		return false
	
	cardinal_direction = new_dir
	
	DirectionChanged.emit(new_dir)
	
	player_sprite.scale.x = -1 if cardinal_direction == Vector2.LEFT else 1
	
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
	
	if hp > 0:
		UpdateHP(-hurt_box.damage)
		PlayerDamaged.emit(hurt_box)
	
	pass


func UpdateHP(value: int) -> void:
	hp = clampi(hp + value, 0, max_hp)
	PlayerHud.UpdateHP(hp, max_hp)
	
	pass


func MakeInvulnerable(_duration: float = 1.0) -> void:
	invulnerable = true
	hit_box.monitoring = false
	
	await get_tree().create_timer(_duration).timeout
	invulnerable = false
	hit_box.monitoring = true
	
	pass


func RevivePlayer() -> void:
	UpdateHP(99)
	
	PlayerManager.player_spawned = false
	
	state_machine.ChangeState($StateMachine/Idle)
	
	PlayerManager.INVENTORY_DATA.WhipeInventory()
	
	PlayerManager.player.animation_player.play('RESET')
	PlayerManager.player.animation_player.play('idle_down')
	
	pass
