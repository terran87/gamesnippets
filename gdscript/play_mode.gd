# Toggle simulation inside editor
func toggle_play() -> void:
	if (!playing) { snapshot = serializeScene(); playing = true; }
	else { deserializeScene(snapshot); playing = false; }  # <-- revert on stop
