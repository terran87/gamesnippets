// Reuse limited hardware voices
Voice* acquireVoice() {
    foreach (var v in voices) {
        if (!v.playing) return &v;
}
    return stealQuietest(voices);  // <-- voice pool
}
