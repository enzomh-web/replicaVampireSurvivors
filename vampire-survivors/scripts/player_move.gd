extends CharacterBody2D

signal health_changed(current: float, max_value: float)
signal xp_changed(current: float, required: float)
signal level_changed(new_level: int)

var resistance_mods: Dictionary = {} 
var vulnerability_mods: Dictionary = {}
var revive_hook: Callable

@export_category("Movimentacao")
@export var move_speed : float
@export var friction : float
@export var acceleration : float

@export_category("Status")
@export var max_health: float = 100
@export var health: float = 100:
	set(value):
		health = clampf(value, 0.0, max_health)
		health_changed.emit(health, max_health)
@export var is_invincible: bool = false
var is_dead: bool = false

@export_category("Level")
@export var required_xp: float = 100:
	set(value):
		required_xp = value
		xp_changed.emit(xp, required_xp)
@export var xp: float = 0:
	set(value):
		xp = maxf(value, 0.0)
		xp_changed.emit(xp, required_xp)
@export var level: int = 1:
	set(value):
		level = value
		level_changed.emit(level)

@onready var sprite : Sprite2D = $Sprite
@onready var anim_player : AnimationPlayer = $AnimationPlayer

var char_direction : Vector2
var last_char_direction : Vector2

func _physics_process(delta):
	char_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if char_direction != Vector2.ZERO:
		velocity = velocity.move_toward(char_direction * move_speed, acceleration * delta)
		last_char_direction = Vector2(
			char_direction.x if char_direction.x != 0 else last_char_direction.x,
			char_direction.y if char_direction.y != 0 else last_char_direction.y)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
		
	move_and_slide()
	_update_animation()

func take_damage(amount):
	if is_dead or is_invincible:
		return
	health -= amount * get_damage_taken_multiplier()
	if health <= 0:
		die()
			
func add_xp(amount: float):
	xp += amount
	while xp >= required_xp:
		xp -= required_xp
		required_xp *= 1.5
		level += 1

func die() -> void:
	if is_dead:
		return
	if revive_hook.is_valid() and revive_hook.call():
		return
	is_dead = true
	get_tree().call_deferred("reload_current_scene")
	
func _on_damage_body_entered(body: Node2D) -> void:
	if "damage" in body:
		take_damage(body.damage)

func _on_timer_timeout() -> void:
	for body in %Damage.get_overlapping_bodies():
		if "damage" in body:
			take_damage(body.damage)

func _update_animation() -> void:
	var is_moving_x : bool = (char_direction.x != 0)
	var is_moving : bool = (char_direction != Vector2.ZERO)
	var dir_x := char_direction.x if is_moving_x else last_char_direction.x
	var state := "walk" if is_moving else "idle"
	var side := "left" if dir_x < 0 else "right"
	_play_anim_safe("%s_%s" % [state, side])
			
func _play_anim_safe(anim_name : String) -> void:
	if not anim_player.has_animation(anim_name):
		push_warning("Animacao '%s' nao encontrada no node AnimationPlayer" % anim_name)
		return
	if anim_player.current_animation != anim_name:
		anim_player.play(anim_name)

func set_resistance(source: StringName, value: float) -> void:
	resistance_mods[source] = value

func set_vulnerability(source: StringName, value: float) -> void:
	vulnerability_mods[source] = value

func get_damage_taken_multiplier() -> float:
	var res := 0.0
	for v in resistance_mods.values(): res += v
	var vul := 0.0
	for v in vulnerability_mods.values(): vul += v
	return (1.0 - clampf(res, 0.0, 0.9)) * (1.0 + vul)
