// Bus groups with independent volume
struct Mixer {
    f32 master = 1, music = 0.8f, sfx = 1, voice = 1;
    f32 busVolume(Bus b) const { return master * /* per-bus */; }  // <-- grouped levels
};
