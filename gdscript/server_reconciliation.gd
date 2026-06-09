# Rewind and replay after server correction
func on_server_state(State authoritative) -> void:
	if (authoritative.pos != predicted.pos)
	player = authoritative
	for inp in unackedInputs:  # <-- replay
