// Bus groups with independent volume
struct Mixer {
    Float master = 1, music = 0.8f, sfx = 1, voice = 1;
    Float busVolume(Bus b) const { return master * /* per-bus */; }  // <-- grouped levels
};
