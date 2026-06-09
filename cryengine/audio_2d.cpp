// Non-positional sound (UI/music)
void Cplay2D::Execute(Sound& s) {
    channel.setVolume(s.volume * masterVolume);
    channel.play(s.buffer);  // <-- no pan/attenuation
}
