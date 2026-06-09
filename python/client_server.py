# Server authoritative simulation
def server_tick():
    for c in clients:
        simulate(world)
        broadcastSnapshot(world)  # <-- server is source of truth
