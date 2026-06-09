// Record inputs, deterministic playback
recordFrame :: proc(const Input& in) { replayLog.push(in); }
playback :: proc() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
