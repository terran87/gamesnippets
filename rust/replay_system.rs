// Record inputs, deterministic playback
fn recordFrame(const &mut Input in) { replayLog.push(in); }
fn playback() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
