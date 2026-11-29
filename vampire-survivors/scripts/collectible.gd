class_name Collectible
extends Area2D

var was_collected: bool = false

func _ready() -> void:
	$Texture.play("default")

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		collect(body)

func collect(player: Node2D) -> void:
	if was_collected:
		return
	was_collected = true

	$Texture.visible = false
	$CollisionShape2D.set_deferred("disabled", true)

	await apply_effect(player)
	queue_free()

# Funcao sobrescrita pelos coletaveis que a herdam
func apply_effect(_player: Node2D) -> void:
	pass
