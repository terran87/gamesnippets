// Record inputs, deterministic playback
void recordFrame(const ref Input in) { replayLog.push(in); }
void playback() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
