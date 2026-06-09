// Bus groups with independent volume
// CPU-side — pseudo HLSL comment form
// struct Mixer {
//     float master = 1, music = 0.8f, sfx = 1, voice = 1;
//     float busVolume(Bus b) const { return master * /* per-bus */; }  // <-- grouped levels
// };
