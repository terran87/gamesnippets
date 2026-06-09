# Decode audio file incrementally
def stream_music(Stream& s):
    if s.bufferLow():
        s.decodeNext(chunkSize)  # <-- disk -> ring buffer -> playback
