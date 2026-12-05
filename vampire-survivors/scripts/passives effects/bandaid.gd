extends PassiveEffect

var _timer: Timer

func start() -> void:
	_timer = Timer.new()
	add_child(_timer)
	_timer.timeout.connect(_heal)

func refresh() -> void:
	_timer.wait_time = params.get("interval", 10.0)
	if _timer.is_stopped():
		_timer.start()

func _heal() -> void:
	var duration: float = params.get("duration", 3.0)
	var total: float = params.get("heal", 20.0)
	var ticks := maxi(1, int(duration / 0.5))
	player.set_vulnerability(&"bandaid", params.get("vulnerability", 0.3))
	for i in ticks:
		await get_tree().create_timer(0.5).timeout
		if not is_instance_valid(player) or player.is_dead:
			return
		player.health += total / ticks
	player.set_vulnerability(&"bandaid", 0.0)
