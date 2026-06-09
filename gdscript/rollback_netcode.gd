# Save states, predict, rollback on mismatch
func netcode_frame(Input local, Input remote) -> void:
	saveState(frame)
	simulate(local, remote)
	if (remoteInput != predictedRemote)
	loadState(frame)
	simulate(local, remote)  # <-- GGPO-style rollback
