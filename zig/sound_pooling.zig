// Reuse limited hardware voices
*Voice acquireVoice() {
    for (voices) |*const| v {
        if (!v.playing) return &v;
}
    return stealQuietest(voices);  // <-- voice pool
}
