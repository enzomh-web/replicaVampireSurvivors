extends CanvasLayer

@export var player: CharacterBody2D
@export var spawner: Node2D

@onready var health_bar := %HealthBar
@onready var xp_bar := %XPBar
@onready var level_label := %Level
@onready var minute_label := %Minute
@onready var second_label := %Second
@onready var level_up_card := %LevelUPCard

func _ready() -> void:
	player.health_changed.connect(update_health)
	player.xp_changed.connect(update_xp)
	player.level_changed.connect(update_level)
	spawner.time_changed.connect(update_time)
	
	update_health(player.health, player.max_health)
	update_xp(player.xp, player.required_xp)
	update_level(player.level)
	update_time(spawner.minute, spawner.second)
	
func update_health(current: float, max_value: float) -> void:
	health_bar.max_value = max_value
	health_bar.value = current
	
func update_xp(current: float, required: float) -> void:
	xp_bar.max_value = required
	xp_bar.value = current
	
func update_level(new_lvl: int) -> void:
	if new_lvl > 1:
		level_up_card.game_pause()
	level_label.text = "Lvl %d" % new_lvl

func update_time(new_minute: int, new_second: int) -> void:
	minute_label.text = "%02d" % new_minute
	second_label.text = "%02d" % new_second
