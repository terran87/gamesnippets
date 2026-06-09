// Reuse limited hardware voices
Voice* acquireVoice() {
    for v in &mut voices {
        if (!v.playing) return &v;
}
    return stealQuietest(voices);  // <-- voice pool
}
