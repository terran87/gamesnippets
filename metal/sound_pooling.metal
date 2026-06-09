// Reuse limited hardware voices
// CPU-side — pseudo Metal comment form
// Voice* acquireVoice() {
// for (auto& v : voices)
// if (!v.playing) return &v;
// return stealQuietest(voices);  // <-- voice pool
// }
