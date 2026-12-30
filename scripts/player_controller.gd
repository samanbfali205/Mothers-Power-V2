extends CharacterBody3D

signal health_changed(current_hp: int, max_hp: int)
signal weapon_changed(weapon_name: String)
signal died

@export var walk_speed: float = 5.5
@export var run_speed: float = 8.5
@export var jump_velocity: float = 5.0
@export var max_hp: int = 100

var hp: int = 100
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var is_attacking: bool = false
var current_weapon: String = "pistol"

var weapon_damage: Dictionary = {
"pistol": 20,
"uzi": 14,
"shotgun": 45,
"ak47": 28,
"sniper": 85
}

func _ready() -> void:
hp = max_hp
current_weapon = GameManager.current_weapon

func _physics_process(delta: float) -> void:
if not is_on_floor():
velocity.y -= gravity * delta

var input_dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
var direction: Vector3 = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

if direction and not is_attacking:
velocity.x = direction.x * walk_speed
velocity.z = direction.z * walk_speed
else:
velocity.x = move_toward(velocity.x, 0, walk_speed)
velocity.z = move_toward(velocity.z, 0, walk_speed)

move_and_slide()

func attack_punch() -> void:
if is_attacking:
return
is_attacking = true
await get_tree().create_timer(0.35).timeout
is_attacking = false

func attack_kick() -> void:
if is_attacking:
return
is_attacking = true
await get_tree().create_timer(0.5).timeout
is_attacking = false

func shoot() -> void:
var dmg: int = weapon_damage.get(current_weapon, 20)
print("Shooting ", current_weapon, " | Damage: ", dmg)

func switch_weapon(weapon_name: String) -> void:
if GameManager.unlocked_weapons.has(weapon_name):
current_weapon = weapon_name
GameManager.current_weapon = weapon_name
weapon_changed.emit(weapon_name)

func take_damage(amount: int) -> void:
hp = max(0, hp - amount)
health_changed.emit(hp, max_hp)
if hp == 0:
died.emit()
