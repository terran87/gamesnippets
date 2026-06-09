// Decode audio file incrementally
void streamMusic(Stream& s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk -> ring buffer -> playback
}
