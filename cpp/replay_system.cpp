// Record inputs, deterministic playback
void recordFrame(const Input& in) { replayLog.push(in); }
void playback() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
