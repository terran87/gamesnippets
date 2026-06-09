// Record inputs, deterministic playback
void UrecordFrame::Run(const Input& in) { replayLog.push(in); }
void Uplayback::Run() {
    simulate(replayLog[frameIndex++]);  // <-- reproduce session
}
