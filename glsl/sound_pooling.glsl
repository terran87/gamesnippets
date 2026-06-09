// Reuse limited hardware voices
// CPU-side technique — pseudo-code in shader comment form
// Voice* acquireVoice() {
//     for (auto& v : voices) {
//         if (!v.playing) return &v;
// }
//     return stealQuietest(voices);  // <-- voice pool
// }