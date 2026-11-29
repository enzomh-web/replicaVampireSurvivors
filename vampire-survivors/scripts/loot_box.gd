extends Collectible

# aumenta em 50% o atributo definido posteriormente no código
# temporario
var buff_percentage : float = 50.00
var invincible_time : float = 5.0

func apply_effect(player : Node2D) -> void:
	var multiplier : float = 1.00 + buff_percentage / 100.00
	var original_material = player.get_node("Sprite").material
	
	player.get_node("Sprite").material = load("res://shaders/outline.tres")
	player.health *= multiplier
	player.is_invincible = true
	
	print("A propriedade Health foi aumentada em %.2f%% e o player ficou invencivel por %.1fs" % [buff_percentage, invincible_time])
	
	await get_tree().create_timer(invincible_time, true).timeout
	
	player.is_invincible = false
	player.get_node("Sprite").material = original_material
	
	print("A invencibilidade acabou")
