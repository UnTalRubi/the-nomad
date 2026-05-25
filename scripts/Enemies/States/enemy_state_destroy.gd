class_name EnemyStateDestroy extends EnemyState

const PICKUP = preload("res://scenes/Entities/Items/item_pickup.tscn")

var _damage_position: Vector2
var _direction: Vector2

@export var anim_name: String = "destroy"
@export var knockback_speed: float = 200.0
@export var decelerate_speed: float = 10.0

@export_category("AI")

@export_category("Item Drops")
@export var drops: Array[DropData]

# What happens when this state is initialized
func Init() -> void:
	enemy.EnemyDestroyed.connect(_OnEnemyDestroyed)
	
	pass

# What happens when the enemy enters a state
func Enter() -> void:
	enemy.invulnerable = true
	
	_direction = enemy.global_position.direction_to(_damage_position)
	
	enemy.SetDirection(_direction)
	enemy.velocity = _direction * -knockback_speed
	
	enemy.UpdateAnimation(anim_name)
	enemy.animation_player.animation_finished.connect(_OnAnimationFinished)
	
	DisableHurtBox()
	
	DropItems()
	
	pass


# What happens when the enemy exits a state
func Exit() -> void:
	
	pass


# What happens during the _process in a state
func Process(delta: float) -> EnemyState:
	enemy.velocity -= enemy.velocity * decelerate_speed * delta
	
	return null


# What happens during the _physics_process in a state
func Physics(_delta: float) -> EnemyState:
	
	return null


func _OnEnemyDestroyed(hurt_box: HurtBox) -> void:
	_damage_position = hurt_box.global_position
	state_machine.ChangeState(self)
	
	pass


func _OnAnimationFinished(_a: String) -> void:
	enemy.queue_free()
	
	pass

func DisableHurtBox() -> void:
	var hurt_box: HurtBox = enemy.get_node_or_null("HurtBox")
	if hurt_box:
		hurt_box.monitoring = false
	
	pass


func DropItems() -> void:
	if drops.size() == 0:
		return
	
	for i in drops.size():
		if drops[i] == null or drops[i].item == null:
			continue
		
		var drop_count: int = drops[i].GetDropCount()
		
		for j in drop_count:
			var drop: ItemPickup = PICKUP.instantiate() as ItemPickup
			
			drop.item_data = drops[i].item
			
			enemy.get_parent().call_deferred("add_child", drop)
			
			drop.global_position = enemy.global_position
			drop.velocity = enemy.velocity.rotated(randf_range(-1.5, 1.5)) * randf_range(0.9, 1.5)
	pass
