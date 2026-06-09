// Non-positional sound (UI/music)
play2D :: proc(Sound& s) {
    channel.setVolume(s.volume * masterVolume);
    channel.play(s.buffer);  // <-- no pan/attenuation
}
