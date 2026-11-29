extends CanvasLayer

@export var player: CharacterBody2D

@onready var health_bar := %HealthBar
@onready var xp_bar := %XPBar

func _ready() -> void:
	player.health_changed.connect(update_health)
	player.xp_changed.connect(update_xp)
	update_health(player.health, player.max_health)
	update_xp(player.xp, player.required_xp)
	
func update_health(current: float, max_value: float) -> void:
	health_bar.max_value = max_value
	health_bar.value = current
	
func update_xp(current: float, required: float) -> void:
	xp_bar.max_value = required
	xp_bar.value = current
