extends Control

@onready var coins_label: Label = $CoinsLabel

func _ready() -> void:
AudioManager.play_track("menu")
update_ui()

func update_ui() -> void:
if coins_label:
coins_label.text = "سکه: " + str(GameManager.coins)

func _on_start_game_pressed() -> void:
GameManager.current_level = 1
get_tree().change_scene_to_file("res://scenes/levels/Level1.tscn")

func _on_shop_pressed() -> void:
get_tree().change_scene_to_file("res://scenes/ui/WeaponShop.tscn")

func _on_daily_puzzle_pressed() -> void:
get_tree().change_scene_to_file("res://scenes/minigames/PuzzleMinigame.tscn")
