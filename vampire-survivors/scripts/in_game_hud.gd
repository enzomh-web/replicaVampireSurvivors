extends CanvasLayer

@export var player: CharacterBody2D

@onready var health_bar := %HealthBar

func _ready() -> void:
	player.health_changed.connect(update_health)
	update_health(player.health, player.max_health)
	
func update_health(current: float, max_value: float) -> void:
	health_bar.max_value = max_value
	health_bar.value = current
