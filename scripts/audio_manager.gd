extends Node

var music_player: AudioStreamPlayer

var tracks: Dictionary = {
	"menu": "res://assets/audio/rap/menu_beat.ogg",
	"level1": "res://assets/audio/rap/level1_city_chase.ogg",
	"level2": "res://assets/audio/rap/level2_dark_hideout.ogg",
	"level3": "res://assets/audio/rap/level3_warehouse_javad.ogg",
	"bonus": "res://assets/audio/rap/bonus_speed_rap.ogg"
}

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	add_child(music_player)

func play_track(track_name: String) -> void:
	if tracks.has(track_name):
		var path = tracks[track_name]
		if ResourceLoader.exists(path):
			var stream = load(path)
			if stream and music_player.stream != stream:
				music_player.stream = stream
				music_player.play()
