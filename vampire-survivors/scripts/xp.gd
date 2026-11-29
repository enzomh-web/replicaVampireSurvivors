extends Collectible

@export var xp_amount: float = 10

func apply_effect(player: Node2D):
	player.add_xp(xp_amount)
