// Reuse limited hardware voices
Voice* acquireVoice() {
    for (v in voices) {
        if (!v.playing) return &v;
}
    return stealQuietest(voices);  // <-- voice pool
}
