// Non-positional sound (UI/music)
void Uplay2D::Run(Sound& s) {
    channel.setVolume(s.volume * masterVolume);
    channel.play(s.buffer);  // <-- no pan/attenuation
}
