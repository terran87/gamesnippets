# Non-positional sound (UI/music)
func play2_d(Sound& s) -> void:
	channel.setVolume(s.volume * masterVolume)
	channel.play(s.buffer)  # <-- no pan/attenuation
