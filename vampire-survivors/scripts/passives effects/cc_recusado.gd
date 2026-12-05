extends PassiveEffect

func start() -> void:
	player.health_changed.connect(func(_c, _m): refresh())

func refresh() -> void:
	var low: bool = player.health <= player.max_health * params.get("low_threshold", 0.3)
	player.set_resistance(&"credit_card", params.get("resistance", 0.1))
	player.set_vulnerability(&"credit_card", params.get("low_vulnerability", 0.2) if low else 0.0)
