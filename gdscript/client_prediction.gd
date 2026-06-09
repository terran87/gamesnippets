# Client moves immediately before ack
func client_update(Input& in) -> void:
	player.pos += in.move * speed * dt  # <-- predict locally
	sendInput(in.seq, in.move)
