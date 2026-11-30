extends Collectible

@export var xp: XP

func apply_effect(player: Node2D):
	player.add_xp(xp.amount)
