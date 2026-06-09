# Save states, predict, rollback on mismatch
def netcode_frame(Input local, Input remote):
    saveState(frame)
    simulate(local, remote)
    if remoteInput != predictedRemote:
        loadState(frame)
        simulate(local, remote)  # <-- GGPO-style rollback
