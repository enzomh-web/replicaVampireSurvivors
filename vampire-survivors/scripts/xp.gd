extends Area2D

var was_collected : bool = false

func _ready() -> void:
	$Texture.play("default")

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("Player"):
		return
		
	collect(body)

func collect(player: Node2D) -> void:
	if was_collected:
		return
		
	was_collected = true
	
	$Texture.visible = false
	$CollisionShape2D.set_deferred("disabled", true)

	apply_effect(player)

func apply_effect(player: Node2D):
	player.xp += 10
	
	if player.xp >= player.required_xp:
		player.level_up()
		
	die()
	
func die() -> void:
	queue_free()
