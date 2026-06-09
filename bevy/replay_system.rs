// Record inputs, deterministic playback
fn recordFrame(const Input& in) { replayLog.push(in); }
fn playback() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
