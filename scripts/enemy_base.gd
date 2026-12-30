extends CharacterBody3D

signal enemy_defeated(reward_coins: int)

@export var max_hp: int = 80
@export var move_speed: float = 3.2
@export var reward_coins: int = 25
@export var is_boss: bool = false

var hp: int = 80
var target: Node3D

func _ready() -> void:
hp = max_hp

func take_damage(amount: int) -> void:
hp = max(0, hp - amount)
if hp == 0:
GameManager.add_coins(reward_coins)
enemy_defeated.emit(reward_coins)
queue_free()
