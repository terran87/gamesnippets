// Non-positional sound (UI/music)
fn play2D(&mut Sound s) {
    channel.setVolume(s.volume * masterVolume);
    channel.play(s.buffer);  // <-- no pan/attenuation
}
