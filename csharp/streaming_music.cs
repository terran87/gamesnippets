// Decode audio file incrementally
void streamMusic(ref Stream s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk . ring buffer . playback
}
