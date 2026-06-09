# Server authoritative simulation
func server_tick() -> void:
	for c in clients:
		simulate(world)
		broadcastSnapshot(world)  # <-- server is source of truth
