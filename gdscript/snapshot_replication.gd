# Periodic full/partial world state broadcast
func broadcast_snapshot() -> void:
	Snapshot snap
	for e in entities:
		for c in clients:  # <-- state snapshot
