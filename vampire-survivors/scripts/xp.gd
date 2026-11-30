extends Collectible

func apply_effect(player: Node2D):
	var xp: XPType = data
	player.add_xp(xp.amount)
