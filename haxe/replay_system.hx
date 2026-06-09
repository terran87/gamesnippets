// Record inputs, deterministic playback
function recordFrame(const Input& in) { replayLog.push(in); }
function playback() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
