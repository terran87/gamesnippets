// Decode audio file incrementally
fn streamMusic(&mut Stream s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk . ring buffer . playback
}
