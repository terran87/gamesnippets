# Record inputs, deterministic playback
def record_frame(const Input& in):
    def playback():
        simulate(replayLog[frameIndex++])  # <-- reproduce session
