extends PanelContainer

@export var all_passives: Array[PassiveData]
var _current_passive: PassiveData

func _ready() -> void:
	add_to_group("level_up_cards")
	get_parent().visible = false

func clear_choice() -> void:
	_current_passive = null

func get_random_passive() -> void:
	var manager = get_tree().get_first_node_in_group("item_manager")

	var taken: Array[PassiveData] = []
	for card in get_tree().get_nodes_in_group("level_up_cards"):
		if card != self and card._current_passive != null:
			taken.append(card._current_passive)

	var candidates: Array[PassiveData] = []
	for p in all_passives:
		if p not in taken and manager.can_offer(p):
			candidates.append(p)

	if candidates.is_empty():
		_current_passive = null
		visible = false
		return

	visible = true
	_current_passive = candidates.pick_random()
	_set_values()

func _set_values() -> void:
	var manager = get_tree().get_first_node_in_group("item_manager")
	var lvl: int = manager.get_level(_current_passive)
	var desc := _current_passive.description

	if lvl < _current_passive.levels.size():
		desc = _current_passive.levels[lvl].get_text()

	$MarginContainer/VBoxContainer/Texture.texture = _current_passive.icon
	$MarginContainer/VBoxContainer/VBoxContainer/Title.text = _current_passive.name
	$MarginContainer/VBoxContainer/VBoxContainer/Description.text = desc

func _on_button_pressed() -> void:
	if _current_passive == null:
		return
	Events.update_passive.emit(_current_passive)
	game_despause()

func game_despause() -> void:
	get_tree().paused = false
	get_parent().visible = false

func game_pause() -> void:
	get_tree().paused = true
	get_parent().visible = true
	get_tree().call_group("level_up_cards", "clear_choice")
	get_tree().call_group("level_up_cards", "get_random_passive")
