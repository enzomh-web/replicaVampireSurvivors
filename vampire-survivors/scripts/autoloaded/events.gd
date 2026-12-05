#script autoload
extends Node

signal enemy_die(pos: Vector2, is_boss: bool)
signal update_passive(passive: PassiveData)
signal passive_leveled(passive: PassiveData, level: int)
