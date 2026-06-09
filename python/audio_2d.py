# Non-positional sound (UI/music)
def play2_d(Sound& s):
    channel.setVolume(s.volume * masterVolume)
    channel.play(s.buffer)  # <-- no pan/attenuation
