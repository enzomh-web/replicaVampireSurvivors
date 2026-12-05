extends Node2D

@export var passive_inventory: Array[PassiveData]
@export var max_slots: int = 3

@export var player: CharacterBody2D
var effects: Dictionary = {}

var levels: Dictionary = {} 

func _ready() -> void:
	add_to_group("item_manager")
	Events.update_passive.connect(add_passive)

func get_level(p: PassiveData) -> int:
	return levels.get(p, 0)

func can_offer(p: PassiveData) -> bool:
	var lvl := get_level(p)
	if lvl > 0:
		return lvl < p.max_levels
	return levels.size() < max_slots

func get_params(p: PassiveData) -> Dictionary:
	var lvl := get_level(p)
	if lvl == 0 or p.levels.size() < lvl:
		return {}
	return p.levels[lvl - 1].params

func add_passive(passive: PassiveData) -> void:
	if levels.has(passive):
		levels[passive] += 1
		if effects.has(passive):
			effects[passive].level_up(levels[passive])
		for child in %PassiveInventory.get_children():
			if child.passive == passive:
				child.update_ui(levels[passive])
				break
	else:
		levels[passive] = 1
		passive_inventory.append(passive)
		if passive.own_script:
			var eff: PassiveEffect = passive.own_script.new()
			player.add_child(eff)
			eff.setup(player, passive, 1)
			effects[passive] = eff
		for child in %PassiveInventory.get_children():
			if child.passive == null:
				child.passive = passive
				child.update_ui(1)
				break
	Events.passive_leveled.emit(passive, levels[passive])
