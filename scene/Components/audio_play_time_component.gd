extends Timer

@export var audio_stram_player_2D: AudioStreamPlayer2D

func _on_timeout() -> void:
	audio_stram_player_2D.play()
