// Record inputs, deterministic playback
void CrecordFrame::Execute(const Input& in) { replayLog.push(in); }
void Cplayback::Execute() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
