extends Area2D

@export var xp_amount: float = 10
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
	player.add_xp(xp_amount)
	
	die()
	
func die() -> void:
	queue_free()
