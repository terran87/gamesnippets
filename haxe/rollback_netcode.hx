// Save states, predict, rollback on mismatch
function netcodeFrame(Input local, Input remote) {
    saveState(frame);
    simulate(local, remote);
    if (remoteInput != predictedRemote) {
        loadState(frame);
        simulate(local, remote);  // <-- GGPO-style rollback
    }
}
