# Periodic full/partial world state broadcast
def broadcast_snapshot():
    Snapshot snap
    for e in entities:
        for c in clients:  # <-- state snapshot
