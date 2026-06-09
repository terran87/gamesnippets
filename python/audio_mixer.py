# Bus groups with independent volume
class Mixer:
    float master = 1, music = 0.8f, sfx = 1, voice = 1
    float busVolume(Bus b) const  # <-- grouped levels
        return master * /* per-bus */
