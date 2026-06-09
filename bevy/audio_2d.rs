// Non-positional sound (UI/music)
fn play2D(Sound& s) {
    channel.setVolume(s.volume * masterVolume);
    channel.play(s.buffer);  // <-- no pan/attenuation
}
