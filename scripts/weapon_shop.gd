extends Control

signal shop_closed
signal weapon_purchased(weapon_id: String)

var catalog: Dictionary = {
"pistol": {"name": "کلت کمری", "price": 0, "damage": 20},
"uzi": {"name": "یوزی رگبار", "price": 300, "damage": 14},
"shotgun": {"name": "شاتگان سنگین", "price": 650, "damage": 45},
"ak47": {"name": "کلاشینکف", "price": 1100, "damage": 28},
"sniper": {"name": "اسنایپر", "price": 1800, "damage": 85}
}

func buy_or_equip(weapon_id: String) -> bool:
if not catalog.has(weapon_id):
return false
if GameManager.unlocked_weapons.has(weapon_id):
GameManager.current_weapon = weapon_id
return true
var price: int = catalog[weapon_id]["price"]
if GameManager.coins >= price:
GameManager.coins -= price
GameManager.unlocked_weapons.append(weapon_id)
GameManager.current_weapon = weapon_id
weapon_purchased.emit(weapon_id)
return true
return false
