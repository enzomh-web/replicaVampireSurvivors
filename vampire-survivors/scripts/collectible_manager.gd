extends Node2D

@export_category("XP")
@export_range(0.0, 1.0) var xp_drop_chance: float = 1.0
@export var xp_scene: PackedScene
@export var xp_types: Array[XPType]

@export_category("LootBox")
@export var lootbox_scene: PackedScene
@export var lootbox_types: Array[LootBoxType]

func _ready() -> void:
	Events.enemy_die.connect(_on_enemy_died)

func _on_enemy_died(pos: Vector2, is_boss: bool):
	spawn_xp(pos)
	if is_boss:
		spawn_lootbox(pos)

func spawn_xp(pos: Vector2):
	if randf() > xp_drop_chance:
		return
	_spawn(xp_scene, _pick_xp(), pos)
	
func spawn_lootbox(pos: Vector2):
	_spawn(lootbox_scene, _pick_lootbox(), pos)
	
func _pick_xp() -> XPType:
	var total := 0.0
	for t in xp_types:
		total += t.weight
	var rand: float = randf() * total
	for t in xp_types:
		rand -= t.weight
		if rand <= 0.0:
			return t
		
	return xp_types.back()
	
func _pick_lootbox() -> LootBoxType:
	var _rand: int = randi_range(1, 4)
	var temp = 1
	for t in lootbox_types:
		if t.tier == temp:
			return t
	return lootbox_types.back()
	
func _spawn(scene: PackedScene, data: CollectibleData, pos: Vector2):
	var instance: Collectible = scene.instantiate()
	instance.data = data
	instance.global_position = pos
	
	get_tree().current_scene.call_deferred("add_child", instance)	
	
	
	
