// Record inputs, deterministic playback
// CPU-side — pseudo WGSL comment form
// void recordFrame(const Input& in) { replayLog.push(in); }
// void playback() {
// simulate(replayLog[frameIndex++]);  // <-- reproduce session
// }
