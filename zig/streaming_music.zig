// Decode audio file incrementally
fn streamMusic(Stream& s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk . ring buffer . playback
}
