// Non-positional sound (UI/music)
void play2D(ref Sound s) {
    channel.setVolume(s.volume * masterVolume);
    channel.play(s.buffer);  // <-- no pan/attenuation
}
