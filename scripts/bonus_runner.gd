extends Node3D

signal bonus_finished(collected_coins: int)

@export_enum("car", "motorcycle", "subway") var mode: String = "car"
@export var forward_speed: float = 16.0
@export var lane_width: float = 3.0
@export var duration_seconds: float = 35.0

var current_lane: int = 0 # -1: left, 0: center, 1: right
var collected_coins: int = 0
var elapsed: float = 0.0
var is_running: bool = true

@onready var player_node: Node3D = $PlayerNode

func _process(delta: float) -> void:
if not is_running:
return
elapsed += delta
if player_node:
player_node.position.z -= forward_speed * delta
var target_x: float = current_lane * lane_width
player_node.position.x = move_toward(player_node.position.x, target_x, 12.0 * delta)
if elapsed >= duration_seconds:
finish_bonus()

func move_left() -> void:
current_lane = max(-1, current_lane - 1)

func move_right() -> void:
current_lane = min(1, current_lane + 1)

func collect_coin(value: int = 10) -> void:
collected_coins += value
GameManager.add_coins(value)

func finish_bonus() -> void:
is_running = false
bonus_finished.emit(collected_coins)
