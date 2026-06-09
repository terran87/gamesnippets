// Record inputs, deterministic playback
// CPU-side technique — pseudo-code in shader comment form
// void recordFrame(const Input& in) { replayLog.push(in); }
// void playback() {
//     simulate(replayLog[frameIndex++]);  // <-- reproduce session
// }