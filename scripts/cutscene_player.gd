extends Control

signal cutscene_finished

@onready var video_player: VideoStreamPlayer = $VideoStreamPlayer
@onready var skip_button: Button = $SkipButton

var queue: Array = []
var next_scene_path: String = ""

func _ready() -> void:
	skip_button.pressed.connect(_on_skip_pressed)
	video_player.finished.connect(_play_next)

func start_sequence(video_paths: Array, next_scene: String) -> void:
	queue = video_paths.duplicate()
	next_scene_path = next_scene
	_play_next()

func _play_next() -> void:
	if queue.is_empty():
		cutscene_finished.emit()
		if next_scene_path != "":
			get_tree().change_scene_to_file(next_scene_path)
		return
	var path = queue.pop_front()
	if ResourceLoader.exists(path):
		video_player.stream = load(path)
		video_player.play()
	else:
		_play_next()

func _on_skip_pressed() -> void:
	video_player.stop()
	_play_next()
