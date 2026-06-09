# Apply reverb preset when inside volume
func update_audio_zones(Listener& L) -> void:
	for z in reverbZones:
		if (contains(z.bounds, L.pos))
		mixer.setReverb(z.preset)  # <-- zone-based FX
