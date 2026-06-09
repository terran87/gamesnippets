# Sound attached to world position
func play3_d(Sound& s, vec3 pos) -> void:
	vec3 rel = pos - listener.pos
	channel.setPan(azimuth(rel))
	channel.setVolume(distanceAtten(length(rel)))  # <-- spatial audio
