# Record inputs, deterministic playback
func record_frame(const Input& in) { replayLog.push(in); }) -> void:
	func playback() -> void:
		simulate(replayLog[frameIndex++])  # <-- reproduce session
