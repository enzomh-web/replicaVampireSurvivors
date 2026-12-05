extends PanelContainer

@export var passive: PassiveData

func update_ui(new_lvl: int) -> void:
	%Icon.texture = passive.icon
	%LevelLabel.text = "Lv %d" % new_lvl
