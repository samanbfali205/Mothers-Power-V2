extends Node

var coins: int = 500
var current_level: int = 1
var is_javad_active: bool = false
var unlocked_weapons: Array = ["pistol"]
var current_weapon: String = "pistol"

var cutscenes_order: Dictionary = {
"intro": [
"res://assets/video/cutscenes/01_park_attack.ogv",
"res://assets/video/cutscenes/02_ambulance.ogv",
"res://assets/video/cutscenes/03_hospital_mohadeseh.ogv",
"res://assets/video/cutscenes/04_yunes_hideout.ogv"
],
"level1_mid": ["res://assets/video/cutscenes/05_milad_weapons.ogv"],
"level1_boss": ["res://assets/video/cutscenes/06_boss1_intro.ogv"],
"level2_start": [
"res://assets/video/cutscenes/07_soudeh_meet.ogv",
"res://assets/video/cutscenes/08_raha_doll_flashback.ogv"
],
"level3_start": [
"res://assets/video/cutscenes/09_clue_warehouse.ogv",
"res://assets/video/cutscenes/10_javad_motorcycle_entry.ogv"
]
}

func add_coins(amount: int) -> void:
coins += amount

func unlock_javad() -> void:
is_javad_active = true
