extends Control

signal puzzle_solved(reward_coins: int)

@export var reward_coins: int = 100

var word_puzzles: Array = [
{"letters": "م ح د ث ه", "answer": "محدثه", "hint": "مادر مبارز و قهرمان داستان"},
{"letters": "ی و ن س", "answer": "یونس", "hint": "رئیس باند خلافکار"},
{"letters": "ا ن ب ا ر", "answer": "انبار", "hint": "محل محاصره در مرحله سه"},
{"letters": "م و ت و ر", "answer": "موتور", "hint": "وسیله ورود جواد از میان شیشه"}
]

var current_index: int = 0

func check_answer(user_text: String) -> bool:
if current_index >= word_puzzles.size():
return false
var target: String = word_puzzles[current_index]["answer"]
if user_text.strip_edges() == target:
GameManager.add_coins(reward_coins)
puzzle_solved.emit(reward_coins)
current_index += 1
return true
return false

func get_current_puzzle() -> Dictionary:
if current_index < word_puzzles.size():
return word_puzzles[current_index]
return {}
