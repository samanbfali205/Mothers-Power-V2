extends CharacterBody3D

@export var follow_speed: float = 5.2
@export var follow_distance: float = 2.8
@export var target_player: Node3D

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready() -> void:
visible = GameManager.is_javad_active
set_physics_process(GameManager.is_javad_active)

func activate_javad() -> void:
GameManager.unlock_javad()
visible = true
set_physics_process(true)

func _physics_process(delta: float) -> void:
if not target_player:
return
if not is_on_floor():
velocity.y -= gravity * delta

var dist = global_position.distance_to(target_player.global_position)
if dist > follow_distance:
var dir = (target_player.global_position - global_position).normalized()
dir.y = 0
velocity.x = dir.x * follow_speed
velocity.z = dir.z * follow_speed
look_at(Vector3(target_player.global_position.x, global_position.y, target_player.global_position.z), Vector3.UP)
else:
velocity.x = move_toward(velocity.x, 0, follow_speed)
velocity.z = move_toward(velocity.z, 0, follow_speed)

move_and_slide()
