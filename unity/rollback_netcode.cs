// Save states, predict, rollback on mismatch
void netcodeFrame(Input local, Input remote) {
    saveState(frame);
    simulate(local, remote);
    if (remoteInput != predictedRemote) {
        loadState(frame);
        simulate(local, remote);  // <-- GGPO-style rollback
    }
}
