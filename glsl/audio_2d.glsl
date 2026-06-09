// Non-positional sound (UI/music)
// CPU-side technique — pseudo-code in shader comment form
// void play2D(Sound& s) {
//     channel.setVolume(s.volume * masterVolume);
//     channel.play(s.buffer);  // <-- no pan/attenuation
// }