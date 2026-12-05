extends Node
class_name PassiveEffect

var player: CharacterBody2D
var passive: PassiveData
var level: int = 1
var params: Dictionary = {}

func setup(p: CharacterBody2D, data: PassiveData, lvl: int) -> void:
	player = p
	passive = data
	_load_level(lvl)
	start()
	refresh()

func level_up(lvl: int) -> void:
	_load_level(lvl)
	refresh()

func _load_level(lvl: int) -> void:
	level = lvl
	if lvl <= passive.levels.size():
		params = passive.levels[lvl - 1].params

func start() -> void: pass
func refresh() -> void: pass
