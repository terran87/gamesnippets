// Decode audio file incrementally
function streamMusic(Stream& s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk . ring buffer . playback
}
