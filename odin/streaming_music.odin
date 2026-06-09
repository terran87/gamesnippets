// Decode audio file incrementally
streamMusic :: proc(Stream& s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk . ring buffer . playback
}
