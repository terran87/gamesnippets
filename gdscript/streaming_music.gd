# Decode audio file incrementally
func stream_music(Stream& s) -> void:
	if (s.bufferLow())
	s.decodeNext(chunkSize)  # <-- disk -> ring buffer -> playback
