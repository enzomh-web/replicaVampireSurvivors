extends PassiveEffect

var _remaining: int = 0

func start() -> void:
	_remaining = params.get("revives", 1)
	player.revive_hook = try_revive

func try_revive() -> bool:
	if _remaining <= 0:
		return false
	_remaining -= 1
	player.health = player.max_health * params.get("revive_pct", 0.5)
	return true
