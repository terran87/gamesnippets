// Save states, predict, rollback on mismatch
// CPU-side technique — pseudo-code in shader comment form
// void netcodeFrame(Input local, Input remote) {
//     saveState(frame);
//     simulate(local, remote);
//     if (remoteInput != predictedRemote) {
//         loadState(frame);
//         simulate(local, remote);  // <-- GGPO-style rollback
//     }
// }