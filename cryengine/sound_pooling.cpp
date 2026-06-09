// Reuse limited hardware voices
Voice* acquireVoice() {
    for (auto& v : voices) {
        if (!v.playing) return &v;
}
    return stealQuietest(voices);  // <-- voice pool
}
